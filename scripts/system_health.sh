#!/bin/bash

REPORT="/home/akash_devops/linux-devops-project/reports/health_report.txt"
LOG="/home/akash_devops/linux-devops-project/logs/system_health.log"

echo "$(date) - Health check started" >> "$LOG"

{
echo "===== SYSTEM HEALTH REPORT ====="

echo ""

echo "Hostname:"
hostname

echo ""

echo "Date:"
date

echo ""

echo "Uptime:"
uptime

echo ""

echo "Memory Usage:"
free -h

echo ""

echo "CPU Usage:"
top -bn1 | grep "Cpu(s)"

echo ""

echo "Disk Usage:"
df -h

echo ""

echo "Running Processes:"
ps aux --sort=-%mem | head

echo ""

echo "===== END REPORT ====="

} > "$REPORT"

echo "$(date) - Health check completed successfully" >> "$LOG"
