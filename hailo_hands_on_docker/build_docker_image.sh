#!/usr/bin/env /usr/bin/bash

pushd Docker

docker build --tag hailo8-docker-lab:latest --file ./Dockerfile .

popd
