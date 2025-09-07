#!/usr/bin/env /usr/bin/bash

# To enable NPU - Add "--device=/dev/accel/accel0", Install "intel-dw-npu" onto the host environment
docker run --rm -d \
        --publish=8086:8086 \
        --volume=./notebooks:/root/notebooks \
        --device=/dev/dri \
        --group-add=$(stat -c %g /dev/dri/render*) \
        --name=ov-lab \
        openvino-docker-lab

echo Waiting for the container to start...
sleep 10

xdg-open http://localhost:8086/lab?token=openvino-docker
#firefox http://localhost:8086/lab?token=openvino-docker
