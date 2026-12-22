FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential cmake git ca-certificates libcurl4-openssl-dev libgomp1 \
    && rm -rf /var/lib/apt/lists/* \
    && git clone --depth 1 https://github.com/ggml-org/llama.cpp.git /src/llama.cpp \
    && cmake -B /src/llama.cpp/build -S /src/llama.cpp -DGGML_NATIVE=OFF -DBUILD_SHARED_LIBS=OFF \
    && cmake --build /src/llama.cpp/build --config Release -j"$(nproc)" --target llama-cli llama-quantize \
    && cp /src/llama.cpp/build/bin/llama-cli /src/llama.cpp/build/bin/llama-quantize /usr/local/bin/ \
    && rm -rf /src/llama.cpp \
    && (id -u ubuntu >/dev/null 2>&1 && userdel -r ubuntu || true) \
    && groupadd -g 1000 polycompute \
    && useradd -m -u 1000 -g 1000 -s /bin/bash polycompute \
    && mkdir -p /workspace /data /models \
    && chown -R 1000:1000 /workspace /data /models
USER polycompute
WORKDIR /workspace
