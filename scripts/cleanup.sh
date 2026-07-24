#!/bin/bash

BACKUP_DIR="/home/akash_devops/linux-devops-project/backups"
LOG="/home/akash_devops/linux-devops-project/logs/backup.log"

echo "$(date) - Cleanup started" >> $LOG

find $BACKUP_DIR -type f -name "*.tar.gz" -mtime +7 -delete

if [ $? -eq 0 ]
then
    echo "$(date) - Cleanup completed successfully" >> $LOG
else
    echo "$(date) - Cleanup failed" >> $LOG
fi
