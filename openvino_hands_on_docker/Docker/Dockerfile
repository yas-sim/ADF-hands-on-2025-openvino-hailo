FROM ubuntu:24.04

WORKDIR /app

ARG OPENVINO_VERSION=2025.2.0

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    wget \
    curl \
    gnupg \
    software-properties-common \
    python3 \
    python3-pip \
    python3-venv \
    python-is-python3 \
    intel-opencl-icd \
    ocl-icd-libopencl1 \
    sudo \
    git && \
    apt-get install -y --no-install-recommends libgl1 && \
    rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /app/venv && \
    . /app/venv/bin/activate && \
    python3 -m pip install -U pip && \
    pip3 install -U setuptools wheel

# venvのpythonを優先させる
ENV PATH="/app/venv/bin:$PATH"

RUN /app/venv/bin/pip3 install --no-cache-dir \
    openvino==${OPENVINO_VERSION} \
    nncf \
    jupyterlab \
    numpy \
    opencv-python \
    matplotlib \
    ipywidgets

# (Optional) OpenVINOの実行には直接必要はない 
RUN /app/venv/bin/pip3 install --no-cache-dir \
    tqdm \
    onnx \
    onnxruntime \
    onnxscript \
    --extra-index-url https://download.pytorch.org/whl/cpu \
    torch \
    torchvision

# Jupyter Labの作業ディレクトリを作成
WORKDIR /root/notebooks

# コンテナがリッスンするポートを8888に設定
EXPOSE 8086

# コンテナ起動時にJupyter Labを実行するコマンド
# --ip=0.0.0.0: コンテナ外からのアクセスを許可
# --allow-root: rootユーザーでの実行を許可
# --no-browser: コンテナ内でブラウザを起動しない
# --NotebookApp.token='openvino-docker': 固定トークンを設定
CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8086", "--no-browser", "--allow-root", "--NotebookApp.token=openvino-docker"]
