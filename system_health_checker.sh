#!/usr/bin/env bash


echo "[$(date +"%Y-%m-%d %H-%M-%S")] Starting System Health check..."
echo "Starting CPU Check..."
sleep 2
status=True
cpu_result=$(top -bn1 | grep "Cpu(s)" | awk -F',' '{print 100 - $4 }')
if (( $(echo "$cpu_result > 80" | bc -l) )); then
   echo "Warning! CPU usage Exceeded threshold, Current Value: ${cpu_result}%"
   status=False
else
   echo "Cpu value is fine: ${cpu_result}%"
fi

echo "Starting Memory Check..."
sleep 2
memory_result=$(free -m | grep "Mem" | awk '{print (1 - ($7/$2))*100}')
if (( $(echo "$memory_result > 60" | bc -l) )); then
   echo "Warning! High Memory Usage detected, Current Usage: ${memory_result}%"
   status=False
else
   echo "Memory Usage Fine: ${memory_result}%"
fi

echo "Starting Disk Check..."
sleep 2
disk_result=$(df -m | awk '$6 == "/" {print (1 - ($4/$2))*100}')
if (( $(echo "$disk_result > 80" | bc -l) )); then
   echo "Warning! High Disk Usage detected, Current Usage: ${disk_result}%"
   status=False
else
   echo "Disk Usage Fine: ${disk_result}%"
fi
