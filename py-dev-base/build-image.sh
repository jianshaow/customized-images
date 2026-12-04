#!/usr/bin/env bash
set -e

if [ -z "$python_ver" ]; then
    python_ver=3.12
fi
echo "Using python version: ${python_ver}"

base_image=jianshao/py-rt-base
docker pull ${base_image}:${python_ver}

image=jianshao/py-dev-base
docker build -t ${image}:$python_ver . --build-context common_ctx=../common \
       --build-arg TAG=${python_ver} $*
docker push ${image}:$python_ver

echo "Done"
