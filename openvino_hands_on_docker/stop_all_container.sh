#!/usr/bin/env /usr/bin/bash

# 実行中のすべてのコンテナIDを取得し、それぞれに対して `docker stop` を実行する
docker stop $(docker ps -q)