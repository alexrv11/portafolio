# Portfolio Chat Agent

Go REST API that wraps a local Ollama LLM to answer questions about Alex Ventura's resume. Designed to run in a Kubernetes cluster and exposed via Cloudflare Tunnel.

## Architecture

```
ChatWidget (portfolio) --> Cloudflare Tunnel --> K8s Cluster
                                                  ├── chat-api (Go, :8080)
                                                  ├── ollama (LLM, :11434)
                                                  └── cloudflared (tunnel)
```

## Local Development

### Prerequisites

- Go 1.23+
- [Ollama](https://ollama.ai) installed locally
- Docker (for container builds)

### Run locally (no K8s)

```bash
# 1. Start Ollama and pull the model
ollama serve &
ollama pull llama3.1:8b

# 2. Run the API
cd agent
OLLAMA_URL=http://localhost:11434 \
OLLAMA_MODEL=llama3.1:8b \
CORS_ORIGIN="*" \
RESUME_PATH=../resume.md \
go run .

# 3. Test
curl -X POST http://localhost:8080/chat \
  -H "Content-Type: application/json" \
  -d '{"sessionId":"test","messages":[{"role":"user","content":"What is your Go experience?"}]}'
```

### Run in local K8s (k3d)

```bash
# 1. Create cluster
k3d cluster create alex-chat --agents 1

# 2. Build and import the API image
cd agent
docker build -t portfolio-agent:latest .
k3d image import portfolio-agent:latest -c alex-chat

# 3. Deploy
kubectl apply -k k8s/

# 4. Pull the LLM model (one-time)
kubectl exec -n agent-chat deploy/ollama -- ollama pull llama3.1:8b

# 5. Port-forward to test
kubectl port-forward -n agent-chat svc/chat-api 8080:8080
```

### Cloudflare Tunnel

```bash
# 1. Create tunnel (one-time)
cloudflared tunnel create alex-chat
cloudflared tunnel route dns alex-chat chat.ventulab.com

# 2. Copy the tunnel token into k8s/cloudflared.yaml

# 3. Redeploy
kubectl apply -f k8s/cloudflared.yaml
```

## API

### POST /chat

Request:
```json
{
  "sessionId": "uuid",
  "messages": [
    { "role": "user", "content": "What is your Go experience?" }
  ]
}
```

Response:
```json
{
  "reply": "I have 8 years of production Go experience..."
}
```

### GET /health

Returns `{"status":"ok"}`.

## Configuration

| Env var | Default | Description |
|---------|---------|-------------|
| `OLLAMA_URL` | `http://localhost:11434` | Ollama API endpoint |
| `OLLAMA_MODEL` | `llama3.1:8b` | Model to use |
| `CORS_ORIGIN` | `https://alex.ventulab.com` | Allowed CORS origin |
| `RESUME_PATH` | `/etc/agent/resume.md` | Path to resume file |
| `PORT` | `8080` | HTTP listen port |
