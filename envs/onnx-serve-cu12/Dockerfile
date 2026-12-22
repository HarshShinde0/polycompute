FROM nvidia/cuda:12.6.3-runtime-ubuntu24.04
ENV DEBIAN_FRONTEND=noninteractive \
    PYTHONUNBUFFERED=1 \
    UV_PIP_SYSTEM_PYTHON=1 \
    UV_BREAK_SYSTEM_PACKAGES=1 \
    PIP_BREAK_SYSTEM_PACKAGES=1
RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 python3-pip libgomp1 curl ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && (id -u ubuntu >/dev/null 2>&1 && userdel -r ubuntu || true) \
    && groupadd -g 1000 polycompute \
    && useradd -m -u 1000 -g 1000 -s /bin/bash polycompute \
    && mkdir -p /workspace /data /models /app \
    && chown -R 1000:1000 /workspace /data /models /app
RUN curl -LsSf https://astral.sh/uv/install.sh | env UV_INSTALL_DIR=/usr/local/bin sh
RUN uv pip install --no-cache \
    onnx onnxruntime-gpu numpy fastapi uvicorn
COPY server.py /app/server.py
USER polycompute
WORKDIR /app
EXPOSE 8000
CMD ["uvicorn", "server:app", "--host", "0.0.0.0", "--port", "8000"]
