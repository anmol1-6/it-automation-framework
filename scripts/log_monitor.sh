#!/bin/bash

LOG_FILE="sample.log"
echo "🔍 Scanning log file for errors..."

if [ ! -f "$LOG_FILE" ]; then
    echo "❌ Log file not found: $LOG_FILE"
    exit 1
fi

while IFS= read -r line; do
    if echo "$line" | grep -q "ERROR"; then
        echo "🚨 ALERT: $line"
    fi
done < "$LOG_FILE"

echo "✅ Log scan complete."
