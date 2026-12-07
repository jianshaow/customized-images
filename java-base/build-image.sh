#!/usr/bin/env bash
set -e

if [ "$java_ver" == "" ]; then
    java_ver=21
fi
echo "Using java version: ${java_ver}"

if [ "$ubuntu_ver" == "" ]; then
    ubuntu_ver=24.04
fi
echo "Using Ubuntu version: ${ubuntu_ver}"

base_image=ubuntu
docker pull ${base_image}:${ubuntu_ver}

image=jianshao/java-base
docker build -t ${image}:${java_ver} . --build-arg TAG=${ubuntu_ver} --build-arg JAVA_VER=${java_ver} --build-context common_ctx=../common $*
docker push ${image}:${java_ver}

echo "Done"
