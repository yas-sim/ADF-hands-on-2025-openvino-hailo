#!/usr/bin/env /usr/bin/bash

# Make sure prerequisites to add repository access are available.
sudo apt update && sudo apt install -y gpg-agent wget

# Add GPG Keys for security
wget -qO - https://repositories.intel.com/gpu/intel-graphics.key | sudo gpg --yes --dearmor --output /usr/share/keyrings/intel-graphics.gpg
wget -qO - https://repositories.intel.com/graphics/intel-graphics.key | sudo gpg --dearmor --output /usr/share/keyrings/intel-graphics.gpg
echo 'deb [arch=amd64 signed-by=/usr/share/keyrings/intel-graphics.gpg] https://repositories.intel.com/graphics/ubuntu focal main' | sudo tee /etc/apt/sources.list.d/intel.gpu.focal.list

sudo apt update

sudo apt install -y ocl-icd-libopencl1 intel-opencl-icd intel-level-zero-gpu level-zero

# これ、重要renderグループに所属してないとGPUにアクセスができない
sudo usermod -a -G render $LOGNAME
