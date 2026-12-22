ARG REGISTRY=cr.hf.co/harshinde/polycompute
FROM ${REGISTRY}:base
USER root
# Pin torch<2.16 because PyTorch 2.16 removed torch.jit.interface used by monai/kornia
RUN uv pip install --no-cache \
    --index-url https://download.pytorch.org/whl/cpu \
    "torch<2.16" torchvision \
    && uv pip install --no-cache \
    monai kornia
USER polycompute
WORKDIR /workspace
