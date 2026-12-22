FROM nvidia/cuda:13.2.0-base-ubuntu24.04
ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    UV_PIP_SYSTEM_PYTHON=1 \
    UV_BREAK_SYSTEM_PACKAGES=1 \
    PIP_BREAK_SYSTEM_PACKAGES=1 \
    KERAS_BACKEND=torch
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 python3-pip python3-dev libgomp1 curl ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && (id -u ubuntu >/dev/null 2>&1 && userdel -r ubuntu || true) \
    && groupadd -g 1000 polycompute \
    && useradd -m -u 1000 -g 1000 -s /bin/bash polycompute \
    && mkdir -p /workspace /data /models \
    && chown -R 1000:1000 /workspace /data /models
RUN curl -LsSf https://astral.sh/uv/install.sh | env UV_INSTALL_DIR=/usr/local/bin sh
RUN uv pip install --no-cache \
    --index-url https://download.pytorch.org/whl/cu132 \
    torch torchvision \
    && uv pip install --no-cache \
    numpy keras onnx onnxscript
USER polycompute
WORKDIR /workspace
