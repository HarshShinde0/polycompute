import os
from contextlib import asynccontextmanager

import numpy as np
import onnxruntime as ort
from fastapi import FastAPI, HTTPException
from pydantic import BaseModel

MODEL_PATH = os.getenv("MODEL_PATH", "/models/mlp.onnx")
session = None


@asynccontextmanager
async def lifespan(_app: FastAPI):
    global session
    if os.path.exists(MODEL_PATH):
        available = ort.get_available_providers()
        providers = [p for p in ("CUDAExecutionProvider", "CPUExecutionProvider") if p in available]
        session = ort.InferenceSession(MODEL_PATH, providers=providers)
    yield


app = FastAPI(title="Polycompute ONNX Serve (GPU)", lifespan=lifespan)


@app.get("/health")
def health():
    return {
        "status": "ok",
        "ort_version": ort.__version__,
        "providers": ort.get_available_providers(),
    }


@app.get("/ready")
def ready():
    return {"ready": session is not None, "model": MODEL_PATH}


class PredictRequest(BaseModel):
    inputs: list[list[float]]


@app.post("/predict")
def predict(req: PredictRequest):
    if session is None:
        raise HTTPException(status_code=503, detail=f"Model not loaded: {MODEL_PATH}")
    arr = np.array(req.inputs, dtype=np.float32)
    input_name = session.get_inputs()[0].name
    outputs = session.run(None, {input_name: arr})
    return {"outputs": outputs[0].tolist(), "shape": list(outputs[0].shape)}
