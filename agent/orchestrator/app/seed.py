"""Seed the vector store with resume chunks and FAQ entries."""

import logging
from concurrent.futures import ThreadPoolExecutor, as_completed

from langchain_core.documents import Document as LCDocument
from langchain_text_splitters import MarkdownHeaderTextSplitter, RecursiveCharacterTextSplitter

from app.config import settings
from app.database import get_session
from app.embeddings import get_embedding
from app.models import Document

logger = logging.getLogger(__name__)

FAQ_ENTRIES = [
    {"content": "Salary expectations: $3,500 - $4,000 USD/month.", "section": "FAQ", "subsection": "Salary"},
    {"content": "Available immediately. Last engagement ended June 2026. Not currently on a project.", "section": "FAQ", "subsection": "Availability"},
    {"content": "No planned vacations until the second half of 2027 at the earliest.", "section": "FAQ", "subsection": "Vacations"},
    {"content": "Not currently working. Last project at Blaze finished June 2026. Looking for a long-term software product role.", "section": "FAQ", "subsection": "Looking for change"},
    {"content": "14+ years of backend experience. Specializing in backend engineering, distributed systems, and cloud-native architectures across fintech, e-commerce, and online gaming.", "section": "FAQ", "subsection": "Backend experience"},
    {"content": "8 years of Go in production, starting at Mercado Libre/Mercado Pago in 2018. Currently building projects with Go including an AI chat agent on Kubernetes.", "section": "FAQ", "subsection": "Go experience"},
    {"content": "8+ years with AWS across Mercado Pago, HookArt, GoodLeap, and Blaze. Used Terraform at Blaze to manage EKS clusters for dev, staging, and production.", "section": "FAQ", "subsection": "AWS experience"},
]

HEADERS_TO_SPLIT = [
    ("#", "title"),
    ("##", "section"),
    ("###", "subsection"),
]


def chunk_resume(resume_text: str) -> list[LCDocument]:
    """Split the resume markdown into chunks by headers, then by size."""
    md_splitter = MarkdownHeaderTextSplitter(
        headers_to_split_on=HEADERS_TO_SPLIT,
        strip_headers=False,
    )
    md_chunks = md_splitter.split_text(resume_text)

    text_splitter = RecursiveCharacterTextSplitter(chunk_size=800, chunk_overlap=100)
    return text_splitter.split_documents(md_chunks)


def _embed_batch_parallel(texts: list[str], max_workers: int = 4) -> list[list[float]]:
    """Generate embeddings for a list of texts in parallel."""
    embeddings: list[list[float] | None] = [None] * len(texts)

    with ThreadPoolExecutor(max_workers=max_workers) as pool:
        future_to_idx = {pool.submit(get_embedding, t): i for i, t in enumerate(texts)}
        for future in as_completed(future_to_idx):
            idx = future_to_idx[future]
            embeddings[idx] = future.result()

    return embeddings  # type: ignore[return-value]


def seed_if_empty():
    """Seed the documents table if it has no rows."""
    with get_session() as session:
        count = session.query(Document).count()
        if count > 0:
            logger.info("Documents table already has %d rows, skipping seed", count)
            return

    logger.info("Seeding documents table...")

    # Load and chunk resume
    try:
        with open(settings.resume_path) as f:
            resume_text = f.read()
    except FileNotFoundError:
        logger.error("Resume not found at %s", settings.resume_path)
        return

    lc_docs = chunk_resume(resume_text)
    logger.info("Resume split into %d chunks", len(lc_docs))

    # Collect all texts for parallel embedding
    texts = [doc.page_content for doc in lc_docs] + [e["content"] for e in FAQ_ENTRIES]
    logger.info("Generating embeddings for %d texts in parallel...", len(texts))
    embeddings = _embed_batch_parallel(texts)

    # Build document rows
    rows = []
    for i, doc in enumerate(lc_docs):
        rows.append(Document(
            content=doc.page_content,
            metadata_=doc.metadata,
            embedding=embeddings[i],
        ))

    offset = len(lc_docs)
    for i, entry in enumerate(FAQ_ENTRIES):
        rows.append(Document(
            content=entry["content"],
            metadata_={"section": entry["section"], "subsection": entry["subsection"]},
            embedding=embeddings[offset + i],
        ))

    logger.info("Embedding complete, inserting %d documents...", len(rows))

    with get_session() as session:
        session.add_all(rows)
        session.commit()

    logger.info("Seeded %d documents into vector store", len(rows))
