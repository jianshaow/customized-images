#!/usr/bin/env bash
set -e

if [ "$java_ver" == "" ]; then
    java_ver=21
fi
echo "Using java version: ${java_ver}"

base_image=jianshao/java-base
docker pull ${base_image}:${java_ver}

image=jianshao/java-dev
docker build -t ${image}:${java_ver} . --build-arg JAVA_VER=${java_ver} --build-context common_ctx=../common $*
docker push ${image}:${java_ver}

echo "Done"
