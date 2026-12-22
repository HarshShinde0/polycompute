FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential gcc g++ clang cmake ninja-build libeigen3-dev libomp-dev ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && (id -u ubuntu >/dev/null 2>&1 && userdel -r ubuntu || true) \
    && groupadd -g 1000 polycompute \
    && useradd -m -u 1000 -g 1000 -s /bin/bash polycompute \
    && mkdir -p /workspace /data /models \
    && chown -R 1000:1000 /workspace /data /models
USER polycompute
WORKDIR /workspace
