#!/usr/bin/env /usr/bin/bash

docker run --rm -d \
        --privileged \
        --publish=8888:8888 \
        --device=/dev/hailo0:/dev/hailo0 \
        --volume=/lib/firmware/hailo:/lib/firmware/hailo:ro \
        --volume=/etc/udev/rules.d:/etc/udev/rules.d:ro \
        --volume=./notebooks:/root/notebooks \
        --name=hailo-lab \
        hailo8-docker-lab

#        --volume=/lib/modules/$(uname -r):/lib/modules/$(uname -r):ro \
#        --volume=/usr/lib:/usr/lib \


echo Waiting for the container to start...
sleep 10

xdg-open http://localhost:8888/lab?token=hailo8-docker
#firefox http://localhost:8888/lab?token=hailo8-docker

#        --group-add=$(stat -c %g /dev/dri/render*) \
