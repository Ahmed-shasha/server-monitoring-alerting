#!/bin/bash

services=("ssh" "docker")

for service in "${services[@]}"
do
    systemctl is-active --quiet $service

    if [ $? -ne 0 ]
    then
        echo "$service is DOWN"
    else
        echo "$service is RUNNING"
    fi
done
