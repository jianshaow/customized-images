ARG TAG=2.14.1-cu132

FROM jianshao/pt-rt-base:${TAG}

USER root
RUN --mount=type=bind,source=packages.txt,target=packages.txt \
    apt-install.sh -f packages.txt

USER devel
RUN --mount=type=bind,source=requirements.txt,target=requirements.txt \
    pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

ENV KERAS_BACKEND=torch
