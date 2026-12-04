#!/usr/bin/env bash
set -e

if [ "$python_ver" == "" ]; then
    python_ver=3.12
fi
echo "Using python version: ${python_ver}"

base_image=jianshao/py-dev-base
docker pull ${base_image}:${python_ver}

image=jianshao/sandbox-base
docker build -t ${image}:latest . --build-context common_ctx=../common \
       --build-arg TAG=${python_ver} $*
docker push ${image}:latest

echo "Done"
