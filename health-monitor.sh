#!usr/bin/bash

LOG_FILE="health.log"

{
echo "Health Monitor"
echo "....$(hostname)...."
echo "....$(date)...."

echo "...Memory Info...."
free -h | grep "Mem" | awk '{print "Total:", $1, "Used:", $3, "Available:", $7}'

echo "....Storage Info...."
df -h | grep -F "/mnt/c" | awk '{print "Total:", $2, "Used:", $3, "Available:", $3}'

echo "....CPU Info...."
cat /proc/cpuinfo | grep -m 1 "model name" | awk -F: '{print "Model Name:", $2}'

echo "....Service Status Check...."

read -p "Enter the service you want to check: " service

if ! command -v systemctl >/dev/null 2>&1; then
	echo "Error: systemctl not found. Please install!"
elif ! systemctl list-unit-files "${service}.service" &>/dev/null; then
	echo "Service ${service} not found."
elif sysemctl is-active "$service" &>/dev/null; then
	echo "Service ${service} is running!"
else
	echo "Service ${service} is not running!"
fi

} | tee -a "$LOG_FILE"
