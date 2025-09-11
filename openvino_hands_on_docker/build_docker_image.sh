#!/usr/bin/env /usr/bin/bash
pushd Docker

docker build --tag openvino-docker-lab:latest -f ./Dockerfile .

popd
