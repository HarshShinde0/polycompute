#!/usr/bin/env bash
set -euo pipefail

REGISTRY="${1:-cr.hf.co/harshinde/polycompute}"
PASS=0
FAIL=0

check() {
  local name="$1"; shift
  echo ">>> Testing ${name} ..."
  if "$@"; then
    echo "    [PASS] ${name}"
    PASS=$((PASS + 1))
  else
    echo "    [FAIL] ${name}"
    FAIL=$((FAIL + 1))
  fi
}

check base docker run --rm "${REGISTRY}:base" \
  python3 -c 'import os, numpy, scipy, pyarrow, polars, duckdb; assert os.getuid()==1000; print("base OK:", numpy.__version__, pyarrow.__version__)'

check native docker run --rm "${REGISTRY}:native" \
  bash -c 'gcc --version | head -n1 && g++ --version | head -n1 && clang --version | head -n1'

check ml docker run --rm "${REGISTRY}:ml" \
  python3 -c 'import sklearn, xgboost, lightgbm, catboost, statsmodels, river; print("ml OK")'

check jax docker run --rm "${REGISTRY}:jax" \
  python3 -c 'import jax, flax, optax, keras; assert keras.backend.backend()=="jax"; print("jax OK:", jax.__version__)'

check convert docker run --rm "${REGISTRY}:convert" \
  python3 -c 'import onnx, onnxruntime, safetensors, optuna, hydra; print("convert OK:", onnxruntime.__version__)'

check openvino docker run --rm "${REGISTRY}:openvino" \
  python3 -c 'import openvino as ov; print("openvino OK:", ov.__version__, ov.Core().available_devices)'

check llamacpp docker run --rm "${REGISTRY}:llamacpp" \
  bash -c 'llama-cli --version | head -n1 && llama-quantize --help | head -n1'

check r docker run --rm "${REGISTRY}:r" \
  Rscript -e 'library(arrow); library(data.table); library(dplyr); cat("r OK\n")'

check julia docker run --rm "${REGISTRY}:julia" \
  julia -e 'using Arrow, Parquet2, IJulia; println("julia OK: ", VERSION)'

check quantum docker run --rm "${REGISTRY}:quantum" \
  python3 -c 'import qiskit, pennylane, cirq; print("quantum OK:", qiskit.__version__, pennylane.__version__, cirq.__version__)'

check geo docker run --rm "${REGISTRY}:geo" \
  bash -c 'gdalinfo --version && python3 -c "import rasterio, geopandas, pystac, xarray, zarr, dask, torchgeo; print(\"geo OK\")"'

check sci-ai docker run --rm "${REGISTRY}:sci-ai" \
  python3 -c 'import monai, kornia, torch; print("sci-ai OK:", monai.__version__, kornia.__version__, torch.__version__)'

check deepchem docker run --rm "${REGISTRY}:deepchem" \
  python3 -c 'import deepchem, rdkit; print("deepchem OK:", deepchem.__version__)'

check jvm-ml docker run --rm "${REGISTRY}:jvm-ml" \
  bash -c 'java -version 2>&1 | head -n1 && python3 -c "import pyspark, h2o; print(\"jvm-ml OK\")"'

check dotnet-ml docker run --rm "${REGISTRY}:dotnet-ml" \
  dotnet --version

check rust-ml docker run --rm "${REGISTRY}:rust-ml" \
  rustc --version

check jupyter-addon docker run --rm "${REGISTRY}:jupyter-addon" \
  jupyter kernelspec list

echo ""
echo "Summary: ${PASS} passed, ${FAIL} failed"
exit "${FAIL}"
