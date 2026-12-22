ARG REGISTRY=cr.hf.co/harshinde/polycompute
FROM ${REGISTRY}:base
USER root
ENV KERAS_BACKEND=jax
RUN uv pip install --no-cache \
    jax flax optax keras
USER polycompute
WORKDIR /workspace
