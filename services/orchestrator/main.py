"""
Simple Orchestrator service using FastAPI.

This service exposes endpoints to call underlying agent services running
inside the same Kubernetes namespace. It demonstrates how the
orchestrator can aggregate responses from multiple agents.
"""

from fastapi import FastAPI
import requests

app = FastAPI()


@app.get("/")
def root() -> dict[str, str]:
    """Health check endpoint for the orchestrator."""
    return {"message": "Hello from Orchestrator"}


@app.get("/call-agent1")
def call_agent1() -> dict[str, object]:
    """Invoke the Agent 1 service via its Kubernetes service DNS name."""
    try:
        response = requests.get(
            "http://agent1-svc.agentic.svc.cluster.local:8080", timeout=5
        )
        return {"agent1": response.json()}
    except requests.RequestException as exc:
        return {"error": f"Failed to reach agent1: {exc}"}


@app.get("/call-agent2")
def call_agent2() -> dict[str, object]:
    """Invoke the Agent 2 service via its Kubernetes service DNS name."""
    try:
        response = requests.get(
            "http://agent2-svc.agentic.svc.cluster.local:8080", timeout=5
        )
        return {"agent2": response.json()}
    except requests.RequestException as exc:
        return {"error": f"Failed to reach agent2: {exc}"}


if __name__ == "__main__":
    # Run the application locally for debugging
    import uvicorn

    uvicorn.run(app, host="0.0.0.0", port=8080)