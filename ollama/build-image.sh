#!/usr/bin/env bash
set -e

if [ "$ollama_ver" == "" ]; then
    ollama_ver=$(curl -sL https://api.github.com/repos/ollama/ollama/releases/latest | grep tag_name | cut -d '"' -f4)
fi
echo "Using ollama version: ${ollama_ver}"

base_tag=latest
docker pull jianshao/sandbox-base:${base_tag}

image=jianshao/ollama
docker build -t ${image}:latest . --build-context common_ctx=../common \
       --build-arg OLLAMA_VER=${ollama_ver} --build-arg TAG=${base_tag} $*
docker tag ${image}:latest ${image}:${ollama_ver}
docker push ${image}:${ollama_ver}
docker push ${image}:latest

echo "Done"
