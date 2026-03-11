#!/bin/bash

# Define variables
SOURCE_DIR="."
BACKUP_DIR="archives"
TIMESTAMP=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_NAME="devops_backup_$TIMESTAMP.tar.gz"

echo "Starting backup process..."

# 1. Create the archives folder if it doesn't exist
if [ ! -d "$BACKUP_DIR" ]; then
    mkdir $BACKUP_DIR
    echo "Created $BACKUP_DIR folder."
fi

# 2. Compress all .sh and .yaml files
# We use tar -czf (c: create, z: gzip, f: file)
tar -czf $BACKUP_DIR/$BACKUP_NAME $SOURCE_DIR/*.sh $SOURCE_DIR/*.yaml

# 3. Check if the backup was successful
if [ $? -eq 0 ]; then
    echo "------------------------------------------"
    echo "SUCCESS: Backup created at $BACKUP_DIR/$BACKUP_NAME"
    echo "------------------------------------------"
else
    echo "ERROR: Backup failed!"
    exit 1
fi
