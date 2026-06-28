FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
  && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    ccache \
    clang \
    cmake \
    curl \
    gdb \
    git \
    libgmp-dev \
    libssl-dev \
    libuv1-dev \
    pkgconf \
    python-is-python3 \
    python3 \
    ripgrep \
    unzip \
  && apt-get clean \
  && rm -rf /var/lib/apt/lists/*

USER vscode

RUN curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf \
  | sh -s -- -y --default-toolchain none

ENV PATH="/home/vscode/.elan/bin:${PATH}"
ENV CCACHE_DIR="/home/vscode/.ccache"
ENV CTEST_OUTPUT_ON_FAILURE="1"

USER vscode
