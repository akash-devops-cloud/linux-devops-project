#!/bin/bash

LOG_FILE="/home/akash_devops/linux-devops-project/logs/application.log"
REPORT="/home/akash_devops/linux-devops-project/reports/error_report.txt"

echo "===== ERROR REPORT =====" > $REPORT

grep -E "ERROR|FAILED|CRITICAL" $LOG_FILE >> $REPORT

echo "===== END REPORT =====" >> $REPORT
