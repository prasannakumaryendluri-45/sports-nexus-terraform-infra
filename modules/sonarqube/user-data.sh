#!/bin/bash
apt update -y
apt install docker.io -y

systemctl start docker
systemctl enable docker

docker run -d \
  --name sonarqube \
  -p 9000:9000 \
  sonarqube:lts-community
