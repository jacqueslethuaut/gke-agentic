"""
Agent 1 service implemented with FastAPI.

This microservice exposes a simple health check endpoint and can be
extended with additional logic. It listens on port 8080 by default.
"""

from fastapi import FastAPI

app = FastAPI()


@app.get("/")
def root() -> dict[str, str]:
    """Return a greeting from Agent 1."""
    return {"message": "Hello from Agent 1"}


if __name__ == "__main__":
    import uvicorn

    uvicorn.run(app, host="0.0.0.0", port=8080)