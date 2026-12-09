ARG BASE=ghcr.io/pok-kernel/pok-ci@sha256:b8c84a214552512f8aca791ad23235698279f80b8d351f45dae69973d7740045
FROM ${BASE}
LABEL org.opencontainers.image.source="https://github.com/pok-kernel/ci-images"
COPY install /tmp/setup/install
RUN bash /tmp/setup/install /opt/osate && rm -rf /tmp/setup
