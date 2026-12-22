REGISTRY ?= cr.hf.co/harshinde/polycompute
TAG      ?= latest

CORE_STACKS     := base native ml jax convert onnx-serve litserve openvino r julia quantum geo sci-ai deepchem jvm-ml dotnet-ml rust-ml jupyter-addon
GPU_STACKS      := pytorch-cu132 tf-cu12
SOURCE_STACKS   := llamacpp
ALL_STACKS      := $(CORE_STACKS) $(GPU_STACKS) $(SOURCE_STACKS)

.PHONY: help build-all build-core build-gpu push-all test config clean

help:
	@echo "Polycompute commands:"
	@echo "  make build STACK=<name>   Build one image (e.g. STACK=base)"
	@echo "  make build-core           Build all CPU images"
	@echo "  make build-gpu            Build CUDA 13.2 & CUDA 12 images"
	@echo "  make build-all            Build all v1.0 images"
	@echo "  make push STACK=<name>    Push one image to $(REGISTRY)"
	@echo "  make test                 Run scripts/smoke_test.sh"
	@echo "  make config               Validate docker-compose.yml"

build:
	@test -n "$(STACK)" || (echo "Usage: make build STACK=<name>" && exit 1)
	docker build -t $(REGISTRY):$(STACK) envs/$(STACK)

build-core:
	@for s in $(CORE_STACKS); do \
		echo "=== Building $$s ==="; \
		docker build -t $(REGISTRY):$$s envs/$$s || exit 1; \
	done

build-gpu:
	@for s in $(GPU_STACKS); do \
		echo "=== Building $$s ==="; \
		docker build -t $(REGISTRY):$$s envs/$$s || exit 1; \
	done

build-all: build-core build-gpu
	docker build -t $(REGISTRY):llamacpp envs/llamacpp

push:
	@test -n "$(STACK)" || (echo "Usage: make push STACK=<name>" && exit 1)
	docker push $(REGISTRY):$(STACK)

test:
	bash scripts/smoke_test.sh $(REGISTRY)

config:
	docker compose --profile core --profile ml --profile train --profile serve --profile quantum --profile geo --profile sci --profile polyglot --profile lab config > /dev/null && echo "Compose config OK"
