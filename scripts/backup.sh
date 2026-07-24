#!/bin/bash

SOURCE="/home/akash_devops/linux-devops-project/backup-data"
DEST="/home/akash_devops/linux-devops-project/backups"
LOG="/home/akash_devops/linux-devops-project/logs/backup.log"

DATE=$(date +%Y-%m-%d)

BACKUP_FILE="$DEST/backup_$DATE.tar.gz"

echo "$(date) - Backup started" >> $LOG

tar -czvf $BACKUP_FILE $SOURCE >> $LOG 2>&1

if [ $? -eq 0 ]
then
    echo "$(date) - Backup completed successfully" >> $LOG
else
    echo "$(date) - Backup failed" >> $LOG
fi

echo "$(date) - Backup process finished and archive created: $BACKUP_FILE" >> $LOG
