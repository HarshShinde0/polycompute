ARG REGISTRY=cr.hf.co/harshinde/polycompute
FROM ${REGISTRY}:base
USER root
RUN uv pip install --no-cache \
    onnx onnxruntime safetensors optuna hydra-core
USER polycompute
WORKDIR /workspace
