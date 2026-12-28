#!/bin/bash

RAM_LIMIT=80
DISK_LIMIT=80

echo "============================="
echo "     LINUX SERVER HEALTH     "
echo "============================="

#System Information

show_system_info() {
echo ""
echo "SERVER INFORMATION"
echo "Hostname: $(hostname)"
echo "Date: $(date)"
echo "Uptime: $(uptimec-p)"
}

#CPU Information

check_cpu() {
echo ""
echo "CPU Information"
load=$(awk '{print $1}' /proc/loadavg)
cores=$(nproc)
echo "CPU Cores: $cores"
echo "CPU load (1 minute): $load"
}

#RAM check
check_ram() {
echo ""
echo "RAM information"
ram_usage=$(free | awk '/^Mem:/{printf "%.0f", ($3/$2)*100}')
free -h
echo "RAM usage: $ram_usage%"

if [ "$ram_usage" -ge "$RAM_LIMIT"]
then
echo "WARNING: RAM usage is high"
else
echo "RAM Status: Normal"
fi
}

#Disk Check

check_disk() {
echo ""
echo " DISK INFORAMTION"
disk_usage=$(df -p / | awk 'NR==2 {gsup("%","",$5); print $5}')
df -h /
echo "Disk Usage: $disk_usage%"

if [ "$disk_usage" -ge "$DISK_LIMIT" ]
then
echo "WARNING: Disk usage is high"
else
echo 
echo "Disk Status: Normal"
fi
}

#Top Process
show_processes(){
echo ""
echo "TOP % CPU CONSUMING"

ps aux | head -6
}

show_system_info
check_cpu
check_ram
check_disk
show_processes


