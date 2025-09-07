FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /app

RUN apt update && apt upgrade -y
RUN apt install -y --no-install-recommends \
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
    git \
    libgl1-mesa-dev && \
    rm -rf /var/lib/apt/lists/*

# HailoRTライブラリをインストール
COPY ./hailort_4.22.0_amd64.deb /app
RUN dpkg -i /app/hailort_4.22.0_amd64.deb && \
    rm      /app/hailort_4.22.0_amd64.deb

RUN python3 -m pip install -U pip && \
    pip3 install -U setuptools wheel && \
    pip3 install --no-cache-dir \
    jupyterlab \
    numpy \
    opencv-python \
    matplotlib \
    tqdm \
    ipywidgets

# PyHailoRT APIをインストール
COPY ./hailort-4.22.0-cp310-cp310-linux_x86_64.whl /app
RUN pip install /app/hailort-4.22.0-cp310-cp310-linux_x86_64.whl && \
    rm          /app/hailort-4.22.0-cp310-cp310-linux_x86_64.whl

# Jupyter Labの作業ディレクトリを作成
WORKDIR /root/notebooks

# コンテナがリッスンするポートを8888に設定
EXPOSE 8888

# コンテナ起動時にJupyter Labを実行するコマンド
# --ip=0.0.0.0: コンテナ外からのアクセスを許可
# --allow-root: rootユーザーでの実行を許可
# --no-browser: コンテナ内でブラウザを起動しない
# --NotebookApp.token='hailo8-docker': 固定トークンを設定
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root", "--NotebookApp.token=hailo8-docker"]
