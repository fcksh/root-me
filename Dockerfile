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
    libc6-dev \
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

COPY challenge/entrypoint.sh /usr/local/bin/entrypoint.sh
COPY --chown=root:root --chmod=400 challenge/root.txt /root/root.txt
COPY challenge/vuln.c /tmp/vuln.c

RUN gcc -Wall -Wextra -o /usr/local/bin/root-me /tmp/vuln.c \
    && chown root:root /usr/local/bin/root-me \
    && chmod 4755 /usr/local/bin/root-me \
    && rm -f /tmp/vuln.c \
    && chmod 755 /usr/local/bin/entrypoint.sh

WORKDIR /home/tony

USER tony

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]