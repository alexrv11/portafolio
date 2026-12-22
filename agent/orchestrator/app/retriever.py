from sqlalchemy import select

from app.config import settings
from app.database import get_session
from app.embeddings import get_embedding
from app.models import Document


def search(query: str, k: int = settings.retrieval_k) -> str:
    """Search for relevant resume chunks using cosine similarity."""
    query_embedding = get_embedding(query)

    stmt = (
        select(Document)
        .order_by(Document.embedding.cosine_distance(query_embedding))
        .limit(k)
    )

    with get_session() as session:
        docs = session.execute(stmt).scalars().all()

    if not docs:
        return "(no relevant context found)"

    chunks = []
    for doc in docs:
        meta = doc.metadata_ or {}
        section = meta.get("section", "")
        subsection = meta.get("subsection", "")
        header = f"[{section}]" if section else ""
        if subsection:
            header += f" [{subsection}]"
        chunks.append(f"{header}\n{doc.content}")

    return "\n\n---\n\n".join(chunks)
