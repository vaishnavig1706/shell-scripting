#!/bin/bash

CPU_THRESHOLD="80"
MEMORY_THRESHOLD="80"
DISK_THRESHOLD="80"

echo "***SYSTEM HEALTH CHECK***"
echo "CPU Utilization"
CPU_IDLE=$(top -bn1 | awk '/Cpu\(s\)/ {print $8}' | tr -d ',')
CPU_USAGE=$(awk -v idle="$CPU_IDLE" 'BEGIN {printf "%.0f", 100-idle}')

echo "CPU usage : ${CPU_USAGE}%"

if [ "$CPU_USAGE" -ge "$CPU_THRESHOLD" ] 
then 
	echo "cpu utilization is high--warning!!!"
else 
	echo "cpu utilization is normal"
fi

echo "Memory Utilization"
MEMORY_USAGE=$(free | awk 'NR==2 {print ($3/$2)*100}') 

echo "Memory Utilization : ${MEMORY_USAGE}%"

if [ "$MEMORY_THRESHOLD" -ge "$MEMORY_USAGE" ]
then
	echo "Memory utilization is high--warning"
else 
	echo "Memory utilization is normal"
fi

echo "Disk utilization"
DISK_USAGE=$(df -P / | awk 'NR==2 {print $5}') 

echo "Disk usage : ${DISK_USAGE}"

if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]
then
	echo "disk utilization is high--warning"
else
	echo "disk utilization is normal"
fi



