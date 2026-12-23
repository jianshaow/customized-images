ARG BASE_IMAGE=debian
ARG TAG=trixie-slim

FROM ${BASE_IMAGE}:${TAG}

ENV DEBIAN_FRONTEND=noninteractive

ARG JAVA_VER=21

RUN --mount=type=bind,from=common_ctx,source=apt-install.sh,target=/usr/local/bin/apt-install.sh \
    --mount=type=bind,source=packages.txt,target=packages.txt \
    apt-install.sh -f packages.txt -p openjdk-${JAVA_VER}-jdk && \
    useradd -ms /bin/bash devel

USER devel
ENV HOME=/home/devel
WORKDIR $HOME
