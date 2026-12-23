ARG BASE_IMAGE=node
ARG TAG=lts-slim

FROM ${BASE_IMAGE}:${TAG}

RUN --mount=type=bind,from=common_ctx,source=apt-install.sh,target=/usr/local/bin/apt-install.sh \
    --mount=type=bind,source=packages.txt,target=packages.txt apt-install.sh -f packages.txt && \
    npm update -g npm yarn && npm install -g pnpm serve --allow-scripts=pnpm && \
    groupmod -n devel node && usermod -l devel -d /home/devel -m node && \
    sed -i 's/^node:/devel:/' /etc/subuid /etc/subgid

COPY --from=common_ctx docker-entrypoint.sh /usr/local/bin/
ENTRYPOINT [ "docker-entrypoint.sh" ]
CMD [ "/bin/bash" ]

USER devel
ENV HOME=/home/devel
WORKDIR $HOME

EXPOSE 3000
