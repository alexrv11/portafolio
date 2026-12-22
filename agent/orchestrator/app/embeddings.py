import httpx

from app.config import settings


def get_embedding(text: str) -> list[float]:
    """Get embedding vector from Ollama."""
    response = httpx.post(
        f"{settings.ollama_url}/api/embeddings",
        json={"model": settings.embedding_model, "prompt": text},
        timeout=30.0,
    )
    response.raise_for_status()
    return response.json()["embedding"]
