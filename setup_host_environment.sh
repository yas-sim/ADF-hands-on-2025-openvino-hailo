#!/usr/bin/env /usr/bin/bash

export TUTORIAL_ROOT=~/tutorial

sudo apt update && sudo apt upgrade -y

sudo apt install -y \
  build-essential \
  binutils \
  gcc-12 \
  g++-12 \
  git \
  dkms \
  linux-headers-$(uname -r) \
  pciutils \
  docker.io

. ${TUTORIAL_ROOT}/scripts/setup_hailo8_pcie_driver.sh
. ${TUTORIAL_ROOT}/scripts/setup_intel_gpu_drivers.sh

# Microsoft Visual Studio Codeをインストール
DEBIAN_FRONTEND=nointeractive sudo dpkg -i ${TUTORIAL_ROOT}/additional_packages/code_1.103.0-1754517494_amd64.deb

sudo usermod -aG docker $(whoami)
newgrp docker
