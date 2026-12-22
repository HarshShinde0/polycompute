ARG REGISTRY=cr.hf.co/harshinde/polycompute
FROM ${REGISTRY}:base
USER root
RUN uv pip install --no-cache \
    scikit-learn xgboost lightgbm catboost statsmodels river
USER polycompute
WORKDIR /workspace
