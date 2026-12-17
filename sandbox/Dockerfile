ARG BASE_IMAGE=jianshao/py-dev-base
ARG TAG=3.12

FROM ${BASE_IMAGE}:${TAG}

USER root
RUN --mount=type=bind,from=common_ctx,source=apt-install.sh,target=/usr/local/bin/apt-install.sh \
    --mount=type=bind,source=packages.txt,target=packages.txt apt-get update && \
    apt-get install -y --no-install-recommends software-properties-common && \
    add-apt-repository -y ppa:xtradeb/apps && \
    apt-get purge -y --auto-remove software-properties-common && \
    apt-install.sh packages.txt

USER devel
RUN --mount=type=bind,source=requirements.txt,target=requirements.txt \
    pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -r requirements.txt && \
    mkdir ${HOME}/data

CMD [ "/bin/bash" ]
