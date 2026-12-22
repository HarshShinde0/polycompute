FROM nvidia/cuda:13.2.0-base-ubuntu24.04
ENV DEBIAN_FRONTEND=noninteractive \
    MAMBA_ROOT_PREFIX=/opt/conda \
    PATH=/opt/conda/envs/geo/bin:/opt/conda/bin:$PATH
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl ca-certificates bzip2 libgomp1 \
    && rm -rf /var/lib/apt/lists/* \
    && curl -Ls https://micro.mamba.pm/api/micromamba/linux-64/latest \
       | tar -xvj -C /usr/local/bin --strip-components=1 bin/micromamba \
    && micromamba create -y -p /opt/conda/envs/geo -c conda-forge \
        python=3.12 gdal rasterio geopandas pystac xarray zarr dask pyproj shapely \
        torchgeo \
    && micromamba clean -a -y \
    && (id -u ubuntu >/dev/null 2>&1 && userdel -r ubuntu || true) \
    && groupadd -g 1000 polycompute \
    && useradd -m -u 1000 -g 1000 -s /bin/bash polycompute \
    && mkdir -p /workspace /data /models \
    && chown -R 1000:1000 /workspace /data /models
RUN /opt/conda/envs/geo/bin/pip install --no-cache-dir --force-reinstall \
    --index-url https://download.pytorch.org/whl/cu132 torch torchvision
USER polycompute
WORKDIR /workspace
