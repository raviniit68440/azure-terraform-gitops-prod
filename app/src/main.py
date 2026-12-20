from fastapi import FastAPI

app = FastAPI(title="Azure GitOps Workload API", version="1.0.0")

@app.get("/health")
def health():
    return {"status": "healthy", "domain": "gitops"}

@app.get("/api/v1/sync-status")
def sync_status():
    return {"flux_v2": "reconciled", "workload_identity": "enabled"}
