ARG REGISTRY=cr.hf.co/harshinde/polycompute
FROM ${REGISTRY}:base
USER root
RUN uv pip install --no-cache openvino
USER polycompute
WORKDIR /workspace
