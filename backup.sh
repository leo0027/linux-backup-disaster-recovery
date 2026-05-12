#!/bin/bash

SRC="/root/linux-backup-disaster-recovery/data/"
DEST="/root/linux-backup-disaster-recovery/backup/"
LOGFILE="/root/linux-backup-disaster-recovery/backup.log"

DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_NAME="backup_$DATE.tar.gz"

mkdir -p $DEST

echo "[$(date)] Backup Started" >> $LOGFILE

#Create backup copy
rsync -av $SRC $DEST/temp_backup >> $LOGFILE 2>&1

#Check if rsync successful
if [ -d "$DEST/temp_backup" ]; then
    tar -czf $DEST/$BACKUP_NAME -C $DEST temp_backup
    rm -rf $DEST/temp_backup
    echo "[$(date)] Backup Completed Successfully" >> $LOGFILE
 else
    echo "Backup Failed - temp_backup not created" >> $LOGFILE
fi
