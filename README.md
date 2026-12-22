# Polycompute

[![CI](https://github.com/HarshShinde0/polycompute/actions/workflows/publish.yml/badge.svg)](https://github.com/HarshShinde0/polycompute/actions/workflows/publish.yml)
[![Release](https://img.shields.io/badge/release-v0.1.0-0969da.svg)](https://huggingface.co/containers/harshinde/polycompute)
[![Python 3.12](https://img.shields.io/badge/Python-3.12-3776AB.svg?logo=python&logoColor=white)](https://www.python.org/downloads/)
[![Hugging Face](https://img.shields.io/badge/HF-cr.hf.co%2Fharshinde%2Fpolycompute-FFD21E.svg?logo=huggingface&logoColor=000)](https://huggingface.co/containers/harshinde/polycompute)

Polycompute is a collection of separate, ready-to-use Docker images for machine learning, AI, scientific computing, quantum circuits, and geospatial work.

Pull only the container you need instead of installing everything on your computer and dealing with version conflicts. Every container runs on Ubuntu 24.04 and shares the same three folders: `/workspace`, `/data`, and `/models`.

- **Code:** https://github.com/HarshShinde0/polycompute
- **Images:** https://huggingface.co/containers/harshinde/polycompute (`cr.hf.co/harshinde/polycompute`)

## Compatibility chart

| Tag | Category | Main tools | Compute | Linux | Windows (WSL2) | macOS (CPU) | On HF CI |
|---|---|---|:---:|:---:|:---:|:---:|:---:|
| `:base` | Core | Python 3.12, pip, uv, libgomp1, NumPy, SciPy, Arrow, Polars, DuckDB | CPU | ✓ | ✓ | ✓ | ✓ |
| `:native` | Core | C / C++, GCC 13.3, G++ 13.3, Clang, CMake, Ninja, Eigen3, OpenMP | CPU | ✓ | ✓ | ✓ | ✓ |
| `:r` | Language | R 4.6.2, arrow, data.table, dplyr | CPU | ✓ | ✓ | ✓ | ✓ |
| `:julia` | Language | Julia 1.13.5, Arrow.jl, Parquet2.jl, IJulia.jl | CPU | ✓ | ✓ | ✓ | ✓ |
| `:jvm-ml` | Language | Java 25 LTS (Temurin), PySpark 4.3, H2O 3.48 | CPU | ✓ | ✓ | ✓ | ✓ |
| `:dotnet-ml` | Language | C# / .NET 10 LTS, ML.NET | CPU | ✓ | ✓ | ✓ | ✓ |
| `:rust-ml` | Language | Rust 1.100.1, Cargo | CPU | ✓ | ✓ | ✓ | ✓ |
| `:ml` | Classic ML | scikit-learn, XGBoost, LightGBM, CatBoost, Statsmodels, River | CPU | ✓ | ✓ | ✓ | ✓ |
| `:pytorch-cu132` | Deep Learning | CUDA 13.2, PyTorch 2.16, TorchVision, Keras 3.16, ONNX | **GPU (CUDA 13.2) + CPU*** | ✓ | ✓ | ✗ | ✓ |
| `:tf-cu12` | Deep Learning | CUDA 12.6, TensorFlow 2.22, Keras 3.16 | **GPU (CUDA 12.6) + CPU*** | ✓ | ✓ | ✗ | ✓ |
| `:jax` | Deep Learning | JAX 0.12.2, Flax, Optax, Keras 3.16 | CPU | ✓ | ✓ | ✓ | ✓ |
| `:jax-cu12` | Deep Learning | CUDA 12.6, JAX (`cuda12`), Flax, Optax, Keras 3.16 | **GPU (CUDA 12.6) + CPU*** | ✓ | ✓ | ✗ | ✓ |
| `:convert` | Models | ONNX 1.24, ORT 1.32, Safetensors, Optuna, Hydra | CPU | ✓ | ✓ | ✓ | ✓ |
| `:onnx-serve` | Serving | ONNX Runtime 1.32 API (`/health`, `/ready`, `/predict`) | CPU | ✓ | ✓ | ✓ | ✓ |
| `:onnx-serve-cu12` | Serving | CUDA 12.6, ONNX Runtime GPU API (auto GPU/CPU) | **GPU (CUDA 12.6) + CPU*** | ✓ | ✓ | ✗ | ✓ |
| `:litserve` | Serving | LitServe 0.2.19 | CPU | ✓ | ✓ | ✓ | ✓ |
| `:openvino` | Serving | OpenVINO 2026.5.1 (x86_64) | CPU | ✓ | ✓ | ✗ | ✓ |
| `:llamacpp` | LLM | `llama-cli`, `llama-quantize` (GGUF) | CPU | ✓ | ✓ | ✓ | ✓ |
| `:quantum` | Quantum | Qiskit 2.6, PennyLane 0.45 + lightning, Cirq 1.8 | CPU | ✓ | ✓ | ✓ | ✓ |
| `:quantum-cu132` | Quantum | CUDA 13.2, Qiskit, PennyLane Lightning GPU, Cirq | **GPU (CUDA 13.2) + CPU*** | ✓ | ✓ | ✗ | ✓ |
| `:geo` | Geospatial | GDAL 3.13, Rasterio, GeoPandas, pystac, Xarray, Zarr, TorchGeo | CPU | ✓ | ✓ | ✓ | ✓ |
| `:geo-cu132` | Geospatial | CUDA 13.2, GDAL 3.13, Rasterio, GeoPandas, TorchGeo (CUDA) | **GPU (CUDA 13.2) + CPU*** | ✓ | ✓ | ✗ | ✓ |
| `:sci-ai` | Science | MONAI 1.6.2, Kornia 0.9.2 (`torch<2.16`) | CPU | ✓ | ✓ | ✓ | ✓ |
| `:deepchem` | Chemistry | DeepChem 2.8.0, RDKit | CPU | ✓ | ✓ | ✓ | ✓ |
| `:jupyter-addon` | Notebook UI | JupyterLab 4.7 (Python 3.12, R 4.6, Julia 1.13 kernels) | CPU | ✓ | ✓ | ✓ | ✓ |

*\*GPU images fall back to CPU when run with `CUDA_VISIBLE_DEVICES=""`.*

**Not supported in Linux Docker:** AMD ROCm and Google Cloud TPU (planned for v2.0), macOS Metal/MLX, Core ML, DirectML, Qualcomm AI Engine, WebNN/WebGPU, and EOL tools (Python 3.11, .NET 8/9, Oracle JDK 21 free tier, MXNet, Caffe, Chainer, Glow, TorchServe, Horovod, Modulus).

## How to use it

### Pull and run a CPU image

```bash
docker pull cr.hf.co/harshinde/polycompute:ml
docker run --rm -it -v "$(pwd):/workspace" cr.hf.co/harshinde/polycompute:ml bash
```

### Pull and run an NVIDIA GPU image

```bash
docker pull cr.hf.co/harshinde/polycompute:pytorch-cu132
docker run --rm --gpus all -it -v "$(pwd):/workspace" cr.hf.co/harshinde/polycompute:pytorch-cu132 bash
```

Swap `pytorch-cu132` with `tf-cu12` for TensorFlow GPU.

### Run a group with Docker Compose

```bash
cp .env.example .env

docker compose --profile core up -d       # base, native, r, julia
docker compose --profile ml up -d         # classic ML
docker compose --profile train up -d      # pytorch-cu132, tf-cu12, jax
docker compose --profile serve up -d      # convert, onnx-serve, litserve, openvino, llamacpp
docker compose --profile geo up -d        # GDAL, Rasterio, GeoPandas, TorchGeo
docker compose --profile sci up -d        # MONAI, Kornia, DeepChem
docker compose --profile quantum up -d    # Qiskit, PennyLane, Cirq
docker compose --profile polyglot up -d   # Java, .NET, Rust
docker compose --profile lab up -d        # JupyterLab at http://localhost:8888/lab
```
