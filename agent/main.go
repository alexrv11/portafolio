package main

import (
	"bytes"
	"context"
	"encoding/json"
	"fmt"
	"io"
	"log/slog"
	"net/http"
	"os"
	"time"

	"go.opentelemetry.io/otel/attribute"
	"go.opentelemetry.io/otel/codes"
	"go.opentelemetry.io/otel/trace"
)

type Message struct {
	Role    string `json:"role"`
	Content string `json:"content"`
}

type ChatRequest struct {
	SessionID string    `json:"sessionId"`
	Messages  []Message `json:"messages"`
}

type ChatResponse struct {
	Reply string `json:"reply"`
}

type OllamaMessage struct {
	Role    string `json:"role"`
	Content string `json:"content"`
}

type OllamaRequest struct {
	Model    string          `json:"model"`
	Messages []OllamaMessage `json:"messages"`
	Stream   bool            `json:"stream"`
}

type OllamaResponse struct {
	Message OllamaMessage `json:"message"`
}

var (
	ollamaURL       string
	ollamaModel     string
	orchestratorURL string
	prompt          string
	allowOrigin     string
	maxMessages     = 10
)

func main() {
	initLogger()
	initMetrics()

	ctx := context.Background()
	shutdownTracer := initTracer(ctx)
	defer shutdownTracer()

	ollamaURL = getEnv("OLLAMA_URL", "http://localhost:11434")
	ollamaModel = getEnv("OLLAMA_MODEL", "llama3.1:8b")
	orchestratorURL = getEnv("ORCHESTRATOR_URL", "")
	allowOrigin = getEnv("CORS_ORIGIN", "https://alex.ventulab.com")
	if orchestratorURL == "" {
		prompt = buildSystemPrompt()
	}

	// Rate limiter: 15 requests/min per IP, burst of 5
	rl := newRateLimiter(15.0/60.0, 5)

	mux := http.NewServeMux()
	mux.HandleFunc("POST /chat", rateLimitMiddleware(rl, botBlockMiddleware(instrumentHandler("/chat", handleChat))))
	mux.HandleFunc("GET /health", instrumentHandler("/health", handleHealth))
	mux.Handle("GET /metrics", metricsHandler())
	mux.HandleFunc("GET /robots.txt", handleRobots)
	mux.HandleFunc("OPTIONS /", handlePreflight)

	port := getEnv("PORT", "8080")
	slog.Info("agent starting",
		"port", port,
		"model", ollamaModel,
		"ollama_url", ollamaURL,
		"orchestrator_url", orchestratorURL,
	)
	if err := http.ListenAndServe(":"+port, mux); err != nil {
		slog.Error("server failed", "error", err)
		os.Exit(1)
	}
}

func handleChat(w http.ResponseWriter, r *http.Request) {
	setCORS(w, r)
	ctx := r.Context()

	var req ChatRequest
	if err := json.NewDecoder(io.LimitReader(r.Body, 64*1024)).Decode(&req); err != nil {
		writeError(w, http.StatusBadRequest, "invalid request body")
		return
	}

	if len(req.Messages) == 0 {
		writeError(w, http.StatusBadRequest, "messages cannot be empty")
		return
	}

	slog.Info("chat request",
		"session_id", req.SessionID,
		"message_count", len(req.Messages),
	)

	// Route to orchestrator (RAG + LangGraph) or direct Ollama
	if orchestratorURL != "" {
		reply, err := callOrchestrator(ctx, req)
		if err != nil {
			writeError(w, http.StatusBadGateway, err.Error())
			return
		}
		writeJSON(w, http.StatusOK, ChatResponse{Reply: reply})
		return
	}

	// Fallback: direct Ollama call
	msgs := req.Messages
	if len(msgs) > maxMessages {
		msgs = msgs[len(msgs)-maxMessages:]
	}

	ollamaMsgs := make([]OllamaMessage, 0, len(msgs)+1)
	ollamaMsgs = append(ollamaMsgs, OllamaMessage{Role: "system", Content: prompt})
	for _, m := range msgs {
		ollamaMsgs = append(ollamaMsgs, OllamaMessage{Role: m.Role, Content: m.Content})
	}

	ollamaReq := OllamaRequest{
		Model:    ollamaModel,
		Messages: ollamaMsgs,
		Stream:   false,
	}

	body, err := json.Marshal(ollamaReq)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "failed to marshal request")
		return
	}

	reply, err := callOllama(ctx, body)
	if err != nil {
		writeError(w, http.StatusBadGateway, err.Error())
		return
	}

	writeJSON(w, http.StatusOK, ChatResponse{Reply: reply})
}

type OrchestratorRequest struct {
	SessionID string    `json:"session_id"`
	Messages  []Message `json:"messages"`
}

type OrchestratorResponse struct {
	Reply string `json:"reply"`
}

func callOrchestrator(ctx context.Context, req ChatRequest) (string, error) {
	ctx, span := tracer.Start(ctx, "orchestrator.chat")
	defer span.End()

	start := time.Now()

	orchReq := OrchestratorRequest{
		SessionID: req.SessionID,
		Messages:  req.Messages,
	}

	body, err := json.Marshal(orchReq)
	if err != nil {
		span.RecordError(err)
		return "", fmt.Errorf("failed to marshal orchestrator request")
	}

	client := &http.Client{Timeout: 120 * time.Second}
	httpReq, err := http.NewRequestWithContext(ctx, http.MethodPost, orchestratorURL+"/chat", bytes.NewReader(body))
	if err != nil {
		span.RecordError(err)
		return "", err
	}
	httpReq.Header.Set("Content-Type", "application/json")

	resp, err := client.Do(httpReq)
	if err != nil {
		duration := time.Since(start).Seconds()
		span.RecordError(err)
		slog.Error("orchestrator call failed", "error", err, "duration_ms", int(duration*1000))
		return "", fmt.Errorf("orchestrator unavailable")
	}
	defer resp.Body.Close()

	duration := time.Since(start).Seconds()

	if resp.StatusCode != http.StatusOK {
		respBody, _ := io.ReadAll(io.LimitReader(resp.Body, 1024))
		slog.Error("orchestrator returned error", "status", resp.StatusCode, "body", string(respBody), "duration_ms", int(duration*1000))
		return "", fmt.Errorf("orchestrator returned an error")
	}

	var orchResp OrchestratorResponse
	if err := json.NewDecoder(resp.Body).Decode(&orchResp); err != nil {
		span.RecordError(err)
		return "", fmt.Errorf("failed to parse orchestrator response")
	}

	slog.Info("orchestrator response", "duration_ms", int(duration*1000), "reply_length", len(orchResp.Reply))
	return orchResp.Reply, nil
}

func callOllama(ctx context.Context, body []byte) (string, error) {
	ctx, span := tracer.Start(ctx, "ollama.chat",
		trace.WithAttributes(
			attribute.String("ollama.model", ollamaModel),
			attribute.String("ollama.url", ollamaURL),
		),
	)
	defer span.End()

	start := time.Now()
	client := &http.Client{Timeout: 120 * time.Second}

	req, err := http.NewRequestWithContext(ctx, http.MethodPost, ollamaURL+"/api/chat", bytes.NewReader(body))
	if err != nil {
		ollamaCallsTotal.WithLabelValues("error").Inc()
		span.RecordError(err)
		span.SetStatus(codes.Error, err.Error())
		slog.Error("ollama request build failed", "error", err)
		return "", err
	}
	req.Header.Set("Content-Type", "application/json")

	resp, err := client.Do(req)
	if err != nil {
		duration := time.Since(start).Seconds()
		ollamaCallDuration.Observe(duration)
		ollamaCallsTotal.WithLabelValues("error").Inc()
		span.RecordError(err)
		span.SetStatus(codes.Error, err.Error())
		slog.Error("ollama call failed", "error", err, "duration_ms", int(duration*1000))
		return "", fmt.Errorf("LLM service unavailable")
	}
	defer resp.Body.Close()

	duration := time.Since(start).Seconds()
	ollamaCallDuration.Observe(duration)

	if resp.StatusCode != http.StatusOK {
		respBody, _ := io.ReadAll(io.LimitReader(resp.Body, 1024))
		ollamaCallsTotal.WithLabelValues("error").Inc()
		span.SetStatus(codes.Error, "non-200 response")
		slog.Error("ollama returned error",
			"status", resp.StatusCode,
			"body", string(respBody),
			"duration_ms", int(duration*1000),
		)
		return "", fmt.Errorf("LLM returned an error")
	}

	var ollamaResp OllamaResponse
	if err := json.NewDecoder(resp.Body).Decode(&ollamaResp); err != nil {
		ollamaCallsTotal.WithLabelValues("error").Inc()
		span.RecordError(err)
		span.SetStatus(codes.Error, err.Error())
		return "", fmt.Errorf("failed to parse LLM response")
	}

	ollamaCallsTotal.WithLabelValues("success").Inc()
	span.SetAttributes(attribute.Int("ollama.reply_length", len(ollamaResp.Message.Content)))
	slog.Info("ollama response",
		"duration_ms", int(duration*1000),
		"reply_length", len(ollamaResp.Message.Content),
	)

	return ollamaResp.Message.Content, nil
}

func handleHealth(w http.ResponseWriter, r *http.Request) {
	setCORS(w, r)
	writeJSON(w, http.StatusOK, map[string]string{"status": "ok"})
}

func handleRobots(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "text/plain")
	w.Write([]byte("User-agent: *\nDisallow: /\n"))
}

func handlePreflight(w http.ResponseWriter, r *http.Request) {
	origin := r.Header.Get("Origin")
	if origin == allowOrigin || allowOrigin == "*" {
		w.Header().Set("Access-Control-Allow-Origin", origin)
	}
	w.Header().Set("Access-Control-Allow-Methods", "POST, GET, OPTIONS")
	w.Header().Set("Access-Control-Allow-Headers", "Content-Type")
	w.WriteHeader(http.StatusNoContent)
}

func setCORS(w http.ResponseWriter, r *http.Request) {
	origin := r.Header.Get("Origin")
	if origin == allowOrigin || allowOrigin == "*" {
		w.Header().Set("Access-Control-Allow-Origin", origin)
	}
	w.Header().Set("Access-Control-Allow-Methods", "POST, GET, OPTIONS")
	w.Header().Set("Access-Control-Allow-Headers", "Content-Type")
}

func writeJSON(w http.ResponseWriter, status int, v any) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	json.NewEncoder(w).Encode(v)
}

func writeError(w http.ResponseWriter, status int, msg string) {
	writeJSON(w, status, map[string]any{"error": map[string]string{"message": msg}})
}

func getEnv(key, fallback string) string {
	if v := os.Getenv(key); v != "" {
		return v
	}
	return fallback
}
