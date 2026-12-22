from typing import TypedDict

from langchain_core.messages import AIMessage, HumanMessage, SystemMessage
from langchain_ollama import ChatOllama
from langgraph.graph import END, StateGraph

from app.config import settings
from app.prompt import SYSTEM_PROMPT
from app.retriever import search


class AgentState(TypedDict):
    messages: list[dict]  # {role, content} from the client
    context: str
    response: str


def retrieve(state: AgentState) -> dict:
    """Retrieve relevant resume chunks based on the last user message."""
    last_msg = ""
    for msg in reversed(state["messages"]):
        if msg["role"] == "user":
            last_msg = msg["content"]
            break

    context = search(last_msg) if last_msg else "(no query)"
    return {"context": context}


def generate(state: AgentState) -> dict:
    """Generate response using Ollama with retrieved context."""
    llm = ChatOllama(
        model=settings.ollama_model,
        base_url=settings.ollama_url,
        temperature=0.7,
    )

    system = SYSTEM_PROMPT.format(context=state["context"])
    lc_messages: list = [SystemMessage(content=system)]

    for msg in state["messages"]:
        if msg["role"] == "user":
            lc_messages.append(HumanMessage(content=msg["content"]))
        elif msg["role"] == "assistant":
            lc_messages.append(AIMessage(content=msg["content"]))

    result = llm.invoke(lc_messages)
    return {"response": result.content}


# Build the graph
graph_builder = StateGraph(AgentState)
graph_builder.add_node("retrieve", retrieve)
graph_builder.add_node("generate", generate)
graph_builder.set_entry_point("retrieve")
graph_builder.add_edge("retrieve", "generate")
graph_builder.add_edge("generate", END)

graph = graph_builder.compile()
