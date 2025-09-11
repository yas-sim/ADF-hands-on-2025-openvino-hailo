#!/usr/bin/env /usr/bin/bash

docker run --rm -v ./notebooks:/home/openvino/models yasu0710/omz_tools:2024.6.0 $@
