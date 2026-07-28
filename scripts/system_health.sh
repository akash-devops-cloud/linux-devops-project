#!/bin/bash

REPORT="/home/akash_devops/linux-devops-project/reports/health_report.txt"
LOG="/home/akash_devops/linux-devops-project/logs/system_health.log"

echo "$(date) - Health check started" >> $LOG

echo "===== SYSTEM HEALTH REPORT =====" > $REPORT

echo "" >> $REPORT

echo "Hostname:" >> $REPORT
hostname >> $REPORT

echo "" >> $REPORT

echo "Date:" >> $REPORT
date >> $REPORT

echo "" >> $REPORT

echo "Uptime:" >> $REPORT
uptime >> $REPORT

echo "" >> $REPORT

echo "Memory Usage:" >> $REPORT
free -h >> $REPORT

echo "" >> $REPORT

echo "CPU Usage:" >> $REPORT
top -bn1 | grep "Cpu(s)" >> $REPORT

echo "" >> $REPORT

echo "Disk Usage:" >> $REPORT
df -h >> $REPORT

echo "" >> $REPORT

echo "Running Processes:" >> $REPORT
ps aux --sort=-%mem | head >> $REPORT

echo "" >> $REPORT

echo "===== END REPORT =====" >> $REPORT

echo "$(date) - Health check completed successfully" >> $LOG
