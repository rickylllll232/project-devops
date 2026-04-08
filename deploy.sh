#!/bin/bash

ACTION=$1
INSTANCE=$2
DIRECTORY=$3
BUCKET=$4

echo "Iniciando deploy..."

python ec2/gestionar_ec2.py $ACTION $INSTANCE

bash s3/backup_s3.sh $DIRECTORY $BUCKET

echo "Deploy finalizado"