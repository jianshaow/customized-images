ARG BASE_IMAGE=node
ARG TAG=lts-slim

FROM ${BASE_IMAGE}:${TAG}

USER root
RUN groupmod -n devel node && usermod -l devel -d /home/devel -m node

USER devel
ENV HOME=/home/devel
WORKDIR $HOME

RUN --mount=type=bind,from=common_ctx,source=apt-install.sh,target=/usr/local/bin/apt-install.sh \
    --mount=type=bind,source=packages.txt,target=packages.txt \
    apt-install.sh packages.txt && npm update -g npm yarn pnpm serve

COPY --from=common_ctx docker-entrypoint.sh /usr/local/bin/
ENTRYPOINT [ "docker-entrypoint.sh" ]
CMD [ "/bin/bash" ]

EXPOSE 3000
