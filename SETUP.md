0. Install host OS
Host OS is should be the Ubuntu 24.04.

- Hailo8 Docker image uses Ubuntu 22.04 as base image but host OS can be Ubuntu 24.04.



1. Setup host PC environment
```sh
./setup_host_environment.sh
```
- Select 'Y' for DKMS question
- Select 'Y' for Intel Graphics driver GPG signature overwrite
- Select 'Y' for Microsoft Visual Studio Code repository adding question


2. Reboot the system
```sh
reboot
```

3. Check if Hailo-8 is properly recognized
```sh
sudo dmesg | grep -i hailo
```
- If the Hailo-8 driver is properly installed and the device is recognized by the OS, you will see some 'hailo' related messages.
- Or, you can check if `/dev/hailo0` device is existing.

4. Build a Docker image for OpenVINO hands-on training.
```sh
cd openvino_handson_docker
./build_docker_image.sh
```

5. Build a Docker image for Hailo-8 hands-on training

```sh
cd hailo_hands_on_docker
./build_docker_image.sh
```

-------------------------------

## Start Hands-on work  

1. Enter either one of `openvino_hands_on_docker` folder or `hailo_hands_on_docker` folder.
```sh
cd openvino_hands_on_docker

or

cd hailo_hands_on_docker
```

2. Start Docker container and a browser for the `Jupyter Lab`  
```sh
./start_jupyter.sh
```

- In case the broweser didn't start automatically, you can open Jupyter lab with the following URLs. Use the web browser on the `host` system.  

	- [OpenVINO Jupyter Lab](http://localhost:8086/lab?token=openvino-docker)
	- [Hailo-8 Jupyter Lab](http://localhost:8888/lab?token=hailo8-docker)



### Memo..
Save docker image to a file
```sh
docker save ubuntu:22.04 | gzip > docker_u2204.tgz
```

Load docker image from a file
```sh
docker load < docker_u2204.tgz
```
