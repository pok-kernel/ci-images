ARG BASE=ghcr.io/pok-kernel/pok-ci@sha256:b8c84a214552512f8aca791ad23235698279f80b8d351f45dae69973d7740045
FROM ${BASE}
LABEL org.opencontainers.image.source="https://github.com/pok-kernel/ci-images"
COPY install declare-init-entrypoint.patch /tmp/setup/
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends gnat-15-i686-linux-gnu \
 && bash /tmp/setup/install /opt/ocarina \
 && rm -rf /tmp/setup /var/lib/apt/lists/*
ENV PATH=/opt/ocarina/bin:$PATH
RUN ocarina --version && i686-linux-gnu-gnatmake-15 --version
