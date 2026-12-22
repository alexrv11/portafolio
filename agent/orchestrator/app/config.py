from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    ollama_url: str = "http://ollama:11434"
    ollama_model: str = "llama3.1:8b"
    embedding_model: str = "nomic-embed-text"
    postgres_url: str = "postgresql+psycopg://agent:agent@postgres:5432/agent"
    resume_path: str = "/etc/agent/resume.md"
    collection_name: str = "resume"
    retrieval_k: int = 5
    port: int = 8000

    model_config = {"env_prefix": ""}


settings = Settings()
