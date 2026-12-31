# Written by Nishant (nishujangra.dev)
# Root-Me: a Linux privilege escalation lab, part of fcksh.
# Intentionally vulnerable: run it locally or in an isolated lab only.

FROM debian:13-slim

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    ca-certificates \
    coreutils \
    findutils \
    gcc \
    iproute2 \
    less \
    net-tools \
    procps \
    sudo \
    vim \
    && rm -rf /var/lib/apt/lists/*

RUN useradd --create-home --shell /bin/bash tony \
    && mkdir -p /opt/root-me \
    && chown root:root /opt/root-me \
    && chmod 755 /opt/root-me

WORKDIR /home/tony

USER tony

CMD ["/bin/bash"]