FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive \
    JULIA_DEPOT_PATH=/opt/julia
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /opt/julia /opt/julia-bin \
    && curl -fsSL https://julialang-s3.julialang.org/bin/linux/x64/1.13/julia-1.13.5-linux-x86_64.tar.gz \
       | tar -xz -C /opt/julia-bin --strip-components=1 \
    && ln -s /opt/julia-bin/bin/julia /usr/local/bin/julia \
    && (id -u ubuntu >/dev/null 2>&1 && userdel -r ubuntu || true) \
    && groupadd -g 1000 polycompute \
    && useradd -m -u 1000 -g 1000 -s /bin/bash polycompute \
    && mkdir -p /workspace /data /models \
    && chown -R 1000:1000 /workspace /data /models /opt/julia
USER polycompute
RUN julia -e 'using Pkg; Pkg.add(["Arrow", "Parquet2", "IJulia"]); using Arrow, Parquet2, IJulia'
WORKDIR /workspace
