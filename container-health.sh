#!/bin/bash

container_name=web-container

if docker ps --format '{{.Names}}' | grep "$container_name"  
then 
	echo "container running"
else 
	echo "container is not running"
fi
