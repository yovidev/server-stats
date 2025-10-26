#!/bin/bash

echo "==================== SERVER STATS ===================="

# CPU Usage
echo -e "\nCPU Usage:"
top -bn1 | grep "Cpu(s)" | awk -F',' '{print $1}' | awk '{printf "Total CPU Usage: %.1f%%\n", 100 - $8}'

# Memory Usage
echo -e "\nMemory Usage:"
free | awk '/Mem:/ {printf "Used: %.1f MB / Total: %.1f MB (%.1f%%)\n", $3/1024, $2/1024, $3/$2 * 100}'

# Disk Usage
echo -e "\nDisk Usage:"
df -h / | awk 'NR==2 {printf "Used: %s / Total: %s (%s used)\n", $3, $2, $5}'

# Top 5 CPU consuming processes
echo -e "\nTop 5 CPU Consuming Processes:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

# Top 5 Memory consuming processes
echo -e "\nTop 5 Memory Consuming Processes:"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6

# OS Version
echo -e "\nOS Version:"
lsb_release -d 2>/dev/null || grep PRETTY_NAME /etc/os-release

# Uptime
echo -e "\nUptime:"
uptime -p

# Load Average
echo -e "\nLoad Average:"
uptime | awk -F'load average:' '{ print $2 }'

# Logged in Users
echo -e "\nLogged in Users:"
who | wc -l

# Failed Login Attempts (last 24 hours)
echo -e "\nFailed Login Attempts (last 24 hours):"
journalctl --since "24 hours ago" | grep "Failed password" | wc -l

echo "======================================================"