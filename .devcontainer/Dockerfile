# Start from the official Go devcontainer image
FROM mcr.microsoft.com/devcontainers/go:1-1.24-bookworm

# Install protobuf compiler (protoc)
RUN apt-get update && apt-get install -y --no-install-recommends \
    protobuf-compiler \
    && rm -rf /var/lib/apt/lists/*
