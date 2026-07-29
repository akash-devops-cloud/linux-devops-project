#!/bin/bash

PROJECT_DIR=$(dirname "$(dirname "$0")")

# shellcheck source=/dev/null
source "$PROJECT_DIR/config/config.conf"


if [ ! -f "$LOG_FILE" ]
then
    echo "ERROR: Log file not found"
    exit 1
fi

{
echo "===== ERROR REPORT ====="
echo "Generated: $(date)"
echo ""

ERROR_COUNT=$(grep -Ec "ERROR|FAILED|CRITICAL" "$LOG_FILE")

echo "Total Errors Found: $ERROR_COUNT"
echo ""

echo "===== CRITICAL ERRORS ====="
grep "CRITICAL" "$LOG_FILE"
echo ""

echo "===== FAILED ERRORS ====="
grep "FAILED" "$LOG_FILE"
echo ""

echo "===== ERROR MESSAGES ====="
grep "^ERROR" "$LOG_FILE"
echo ""

echo "===== END REPORT ====="

} > "$REPORT"
