#!/bin/bash

TARGET_DIR="temp_files"
DAYS=7

echo "🧹 Starting file cleanup..."

if [ ! -d "$TARGET_DIR" ]; then
    echo "❌ Directory not found: $TARGET_DIR"
    exit 1
fi

find "$TARGET_DIR" -type f -mtime +$DAYS -print -delete

echo "✅ Cleanup complete. Files older than $DAYS days removed."
