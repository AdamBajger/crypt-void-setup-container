# Pinned by tag + digest for reproducible builds; bump both together.
# Tags: https://github.com/void-linux/void-containers/pkgs/container/void-glibc
FROM ghcr.io/void-linux/void-glibc:20261201R1@sha256:29553a65c00385e351b6cf4991a59f5197294f5729b87395ac122614626828b0

ARG VOID_XBPS_REPOSITORY="https://repo-default.voidlinux.org/current"

# Synchronise and upgrade the package index, then install all tools required
# to orchestrate the encrypted disk setup from within the container.
RUN xbps-install -yuS \
        --repository "${VOID_XBPS_REPOSITORY}" \
        xbps && \
    xbps-install -y \
        --repository "${VOID_XBPS_REPOSITORY}" \
        cryptsetup \
        gnupg \
        curl \
        jq \
        lvm2 \
        parted \
        dosfstools \
        e2fsprogs \
        util-linux \
        xtools \
        xbps && \
    rm -rf /var/cache/xbps/*

WORKDIR /setup

ENTRYPOINT ["/setup/entrypoint.sh"]
