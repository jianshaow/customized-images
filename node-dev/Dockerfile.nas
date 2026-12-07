ARG BASE_IMAGE=jianshao/node-dev
ARG TAG=lts

FROM ${BASE_IMAGE}:${TAG}

USER root
RUN usermod -u 1034 -g users devel && chown -R devel:users /home/devel

USER devel
ENV HOME=/home/devel
WORKDIR ${HOME}
