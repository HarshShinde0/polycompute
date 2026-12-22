ARG REGISTRY=cr.hf.co/harshinde/polycompute
FROM ${REGISTRY}:base
USER root
RUN apt-get update && apt-get install -y --no-install-recommends \
    bzip2 \
    && rm -rf /var/lib/apt/lists/* \
    && curl -Ls https://micro.mamba.pm/api/micromamba/linux-64/latest \
       | tar -xvj -C /usr/local/bin --strip-components=1 bin/micromamba
ENV MAMBA_ROOT_PREFIX=/opt/conda \
    JULIA_DEPOT_PATH=/opt/julia \
    PATH=/opt/conda/bin:$PATH
RUN uv pip install --no-cache jupyterlab ipykernel
RUN micromamba create -y -p /opt/conda/envs/r_env -c conda-forge \
        r-base r-irkernel \
    && micromamba clean -a -y \
    && /opt/conda/envs/r_env/bin/Rscript -e "IRkernel::installspec(user = FALSE, name = 'ir', displayname = 'R 4.6.2 (Polycompute)')"
RUN mkdir -p /opt/julia /opt/julia-bin \
    && curl -fsSL https://julialang-s3.julialang.org/bin/linux/x64/1.13/julia-1.13.5-linux-x86_64.tar.gz \
       | tar -xz -C /opt/julia-bin --strip-components=1 \
    && ln -s /opt/julia-bin/bin/julia /usr/local/bin/julia \
    && chown -R 1000:1000 /opt/julia
RUN python3 -m ipykernel install --name polycompute-py312 --display-name "Python 3.12 (Polycompute)"
USER polycompute
RUN julia -e 'using Pkg; Pkg.add("IJulia"); using IJulia; IJulia.installkernel("Julia 1.13.5 (Polycompute)")'
WORKDIR /workspace
EXPOSE 8888
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--ServerApp.token="]
