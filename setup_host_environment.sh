#!/usr/bin/env /usr/bin/bash

export TUTORIAL_ROOT=~/ADF-hands-on-2025-openvino-hailo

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
  clinfo \
  wget curl cmake \
  python3-venv python3-pip python-is-python3 \
  docker.io

. ${TUTORIAL_ROOT}/scripts/setup_hailo8_pcie_driver.sh
. ${TUTORIAL_ROOT}/scripts/setup_intel_gpu_drivers.sh

# Microsoft Visual Studio Codeを等をインストール (if it exists)
if [ ! -d "${TUTORIAL_ROOT}/additional_packages" ]; then
  DEBIAN_FRONTEND=nointeractive sudo dpkg -i ${TUTORIAL_ROOT}/additional_packages/*.deb
fi

sudo usermod -aG docker $(whoami)
newgrp docker
