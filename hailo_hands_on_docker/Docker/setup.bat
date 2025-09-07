export DEBIAN_FRONTEND=noninteractive

mkdir -p /app
cd /app

apt update && \
apt install -y --no-install-recommends \
    wget \
    curl \
    software-properties-common \
    python3 \
    python3-pip \
    python3-dev \
    python-is-python3 \
    sudo \
    build-essential \
    binutils \
    git && \
rm -rf /var/lib/apt/lists/*

dpkg -i /app/hailort_4.22.0_amd64.deb
rm      /app/hailort_4.22.0_amd64.deb

python3 -m pip install -U pip
pip3 install -U setuptools wheel
pip3 install --no-cache-dir \
    jupyterlab \
    numpy \
    opencv-python \
    matplotlib \
    tqdm \
    ipywidgets

pip3 install /app/hailort-4.22.0-cp310-cp310-linux_x86_64.whl
rm          /app/hailort-4.22.0-cp310-cp310-linux_x86_64.whl

mkdir -p /root/notebooks
cd /root/notebooks
jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --allow-root --NotebookApp.token=hailo8-docker
