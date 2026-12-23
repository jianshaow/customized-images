ARG BASE_IMAGE=ubuntu
ARG TAG=22.04

FROM ${BASE_IMAGE}:${TAG}

COPY apt-install.sh /usr/local/bin/
RUN --mount=type=bind,source=packages.txt,target=packages.txt \
    apt-install.sh -f packages.txt && \
    useradd -ms /bin/bash devel

USER devel
ENV HOME=/home/devel

WORKDIR $HOME
