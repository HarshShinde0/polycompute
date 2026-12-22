ARG REGISTRY=cr.hf.co/harshinde/polycompute
FROM ${REGISTRY}:base
USER root
RUN uv pip install --no-cache \
    qiskit pennylane pennylane-lightning cirq
USER polycompute
WORKDIR /workspace
