#!/bin/bash
#
THRESHOLD=80
DISK_USAGE=$(df -P / | awk 'NR==2 {print $5}' | tr -d '%')

echo "current disk usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -gt "$THRESHOLD" ]
then 
	echo "***WORNING about disk***"
else
	echo "normal"
fi
