FROM rust:1.96-slim-bookworm@sha256:e18a79fc84dfcfc3ab5ba72290398a644c135c97eaa881447fddc354ee4701a3 AS rust
FROM ubuntu:26.04

LABEL org.opencontainers.image.source="https://github.com/pok-kernel/ci-images"

RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
      aria2 autoconf automake build-essential ca-certificates clang-format-21 \
      curl gcc-15-powerpc-linux-gnu gcc-15-sparc64-linux-gnu git gnat gprbuild \
      libtool libxml2-utils meson ninja-build openjdk-21-jdk-headless patch \
      python3-yaml qemu-system-ppc qemu-system-sparc qemu-system-x86 unzip \
 && rm -rf /var/lib/apt/lists/*

ENV JAVA_HOME=/usr/lib/jvm/java-21-openjdk-amd64 \
    RUSTUP_HOME=/usr/local/rustup \
    PATH=/usr/local/cargo/bin:$PATH
COPY --from=rust /usr/local/rustup /usr/local/rustup
COPY --from=rust /usr/local/cargo/bin /usr/local/cargo/bin

RUN gcc --version && powerpc-linux-gnu-gcc-15 --version \
 && sparc64-linux-gnu-gcc-15 --version && qemu-system-i386 --version \
 && qemu-system-ppc --version && qemu-system-sparc --version \
 && rustc --version && cargo --version && java -version \
 && meson --version && ninja --version && clang-format-21 --version \
 && python3 -c 'import yaml' && xmllint --version && gprbuild --version
