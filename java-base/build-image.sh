#!/usr/bin/env bash
set -e

if [ "$java_ver" == "" ]; then
    java_ver=21
fi
echo "Using java version: ${java_ver}"

if [ "$debian_ver" == "" ]; then
    debian_ver=trixie-slim
fi
echo "Using Debian version: ${debian_ver}"

base_image=debian
docker pull ${base_image}:${debian_ver}

image=jianshao/java-base
docker build -t ${image}:${java_ver} . --build-arg TAG=${debian_ver} --build-arg JAVA_VER=${java_ver} --build-context common_ctx=../common $*
docker push ${image}:${java_ver}

echo "Done"
