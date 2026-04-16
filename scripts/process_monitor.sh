#!/bin/bash

PROCESS="python3"

echo "🔍 Checking if $PROCESS is running..."

if pgrep -x "$PROCESS" > /dev/null; then
    echo "✅ $PROCESS is running. No action needed."
else
    echo "🚨 ALERT: $PROCESS is NOT running! Immediate attention required."
fi

echo "✅ Process check complete."
