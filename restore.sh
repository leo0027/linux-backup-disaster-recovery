#!/bin/bash

BACKUP_FILE=$1
DEST="/data/"

if [ -z "$BACKUP_FILE" ]; then
	    echo "Usage: $0 <backup-file>"
	        exit 1
fi

mkdir -p /restore_temp

tar -xzf $BACKUP_FILE -C /restore_temp

rsync -av /restore_temp/temp_backup/ $DEST

rm -rf /restore_temp

echo "Restore Completed Successfully"
