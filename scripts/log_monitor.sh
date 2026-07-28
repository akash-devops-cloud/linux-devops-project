#!/bin/bash

PROJECT_DIR=$(dirname "$(dirname "$0")")
source "$PROJECT_DIR/config/config.conf"


if [ ! -f "$LOG_FILE" ]
then
    echo "ERROR: Log file not found"
    exit 1
fi

echo "===== ERROR REPORT =====" > $REPORT
echo "Generated: $(date)" >> $REPORT
echo "" >> $REPORT

ERROR_COUNT=$(grep -Ec "ERROR|FAILED|CRITICAL" $LOG_FILE)

echo "Total Errors Found: $ERROR_COUNT" >> $REPORT
echo "" >> $REPORT

echo "===== CRITICAL ERRORS =====" >> $REPORT
grep "CRITICAL" $LOG_FILE >> $REPORT
echo "" >> $REPORT

echo "===== FAILED ERRORS =====" >> $REPORT
grep "FAILED" $LOG_FILE >> $REPORT
echo "" >> $REPORT

echo "===== ERROR MESSAGES =====" >> $REPORT
grep "^ERROR" $LOG_FILE >> $REPORT
echo "" >> $REPORT

echo "===== END REPORT =====" >> $REPORT
