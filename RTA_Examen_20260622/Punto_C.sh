#!/bin/bash
cd ~/UTN-FRA_SO_Examenes/202406/docker/
docker build -t web1-santos .
docker tag web1-santos lautarosantoscsrm/web1-santos
docker login -u lautarosantoscsrm
docker push lautarosantoscsrm/web1-santos
docker run -d -p 8080:80 lautarosantoscsrm/web1-santos
