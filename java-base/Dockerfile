ARG BASE_IMAGE=ubuntu
ARG TAG=24.04

FROM ${BASE_IMAGE}:${TAG}

ARG JAVA_VER=21

RUN --mount=type=bind,from=common_ctx,source=apt-install.sh,target=/usr/local/bin/apt-install.sh \
    --mount=type=bind,source=packages.txt,target=packages.txt \
    apt-install.sh packages.txt openjdk-${JAVA_VER}-jdk && \
    groupmod -n devel ubuntu && usermod -l devel -d /home/devel -m ubuntu && \
    sed -i 's/^ubuntu:/devel:/' /etc/subuid /etc/subgid

USER devel
ENV HOME=/home/devel

WORKDIR $HOME
