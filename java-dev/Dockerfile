ARG JAVA_VER=21

FROM jianshao/java-base:${JAVA_VER}

USER root
RUN --mount=type=bind,from=common_ctx,source=apt-install.sh,target=/usr/local/bin/apt-install.sh \
    --mount=type=bind,source=packages.txt,target=packages.txt apt-install.sh -f packages.txt

COPY --from=common_ctx docker-entrypoint.sh /usr/local/bin/
ENTRYPOINT [ "docker-entrypoint.sh" ]
CMD [ "/bin/bash" ]

USER devel
