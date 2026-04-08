#!/bin/bash

DIRECTORY=$1
BUCKET=$2

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="backup_$TIMESTAMP.tar.gz"

tar -czf $BACKUP_FILE $DIRECTORY

aws s3 cp $BACKUP_FILE s3://$BUCKET/

echo "Backup realizado $TIMESTAMP" >> logs/backup.log