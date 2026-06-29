#!/bin/bash

SOURCE_DIR="/workspaces/bash-ubuntu"
BACKUP_DIR="/backup"
S3_BUCKET="s3://my-backup-bucket-name-12345"

# Create backup directory
sudo mkdir -p "$BACKUP_DIR"

# Copy source into backup directory
sudo cp -r "$SOURCE_DIR" "$BACKUP_DIR"

# Sync backup directory to S3 bucket
aws s3 sync "$BACKUP_DIR" "$S3_BUCKET" --delete

# Status message
if [ $? -eq 0 ]; then
  echo "✅ Backup completed successfully."
else
  echo "❌ Backup failed."
fi

