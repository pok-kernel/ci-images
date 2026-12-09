ARG BASE
FROM ${BASE}
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends ccache \
 && rm -rf /var/lib/apt/lists/* \
 && ln -s /usr/bin/ccache /usr/local/bin/powerpc-linux-gnu-gcc-15 \
 && ln -s /usr/bin/ccache /usr/local/bin/sparc64-linux-gnu-gcc-15 \
 && ccache --version
