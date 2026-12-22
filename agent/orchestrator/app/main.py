import asyncio
import logging
import os
import sys
import traceback
from contextlib import asynccontextmanager

from alembic import command
from alembic.config import Config
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel

from app.config import settings
from app.embeddings import get_embedding
from app.graph import graph
from app.seed import seed_if_empty

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(name)s: %(message)s",
    stream=sys.stderr,
    force=True,
)
logger = logging.getLogger(__name__)

# Background task handle for the keep-alive loop
_keep_alive_task: asyncio.Task | None = None

KEEP_ALIVE_INTERVAL = 240  # seconds (Ollama default eviction is 5 min)


def run_migrations():
    """Run Alembic migrations to head."""
    ini_path = os.path.join(os.path.dirname(os.path.dirname(__file__)), "alembic.ini")
    alembic_cfg = Config(ini_path)
    alembic_cfg.set_main_option("script_location", os.path.join(os.path.dirname(os.path.dirname(__file__)), "alembic"))
    command.upgrade(alembic_cfg, "head")


def warmup_models():
    """Pre-warm Ollama models by running a dummy embedding + chat."""
    from langchain_ollama import ChatOllama
    from langchain_core.messages import HumanMessage

    logger.info("Warming up embedding model (%s)...", settings.embedding_model)
    get_embedding("warmup")

    logger.info("Warming up chat model (%s)...", settings.ollama_model)
    llm = ChatOllama(
        model=settings.ollama_model,
        base_url=settings.ollama_url,
        temperature=0.0,
        num_predict=1,
    )
    llm.invoke([HumanMessage(content="hi")])

    logger.info("Models warm")


async def _keep_alive_loop():
    """Ping Ollama periodically to prevent model eviction."""
    while True:
        await asyncio.sleep(KEEP_ALIVE_INTERVAL)
        try:
            get_embedding("keepalive")
        except Exception:
            logger.warning("Keep-alive ping failed", exc_info=True)


@asynccontextmanager
async def lifespan(app: FastAPI):
    global _keep_alive_task

    print("[lifespan] Running database migrations...", file=sys.stderr, flush=True)
    try:
        run_migrations()
    except Exception:
        traceback.print_exc()
    print("[lifespan] Seeding vector store...", file=sys.stderr, flush=True)
    try:
        seed_if_empty()
    except Exception:
        traceback.print_exc()
    print("[lifespan] Warming up models...", file=sys.stderr, flush=True)
    try:
        warmup_models()
    except Exception:
        traceback.print_exc()

    _keep_alive_task = asyncio.create_task(_keep_alive_loop())
    print("[lifespan] Orchestrator ready", file=sys.stderr, flush=True)
    yield

    if _keep_alive_task:
        _keep_alive_task.cancel()


app = FastAPI(title="Alex Agent Orchestrator", lifespan=lifespan)


class Message(BaseModel):
    role: str
    content: str


class ChatRequest(BaseModel):
    session_id: str = ""
    messages: list[Message]


class ChatResponse(BaseModel):
    reply: str


@app.post("/chat", response_model=ChatResponse)
async def chat(req: ChatRequest):
    if not req.messages:
        raise HTTPException(status_code=400, detail="messages cannot be empty")

    messages = [{"role": m.role, "content": m.content} for m in req.messages[-10:]]

    try:
        result = graph.invoke({
            "messages": messages,
            "context": "",
            "response": "",
        })
    except Exception:
        traceback.print_exc()
        raise HTTPException(status_code=500, detail="chat processing failed")

    return ChatResponse(reply=result["response"])


@app.get("/health")
async def health():
    return {"status": "ok"}


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=settings.port)
