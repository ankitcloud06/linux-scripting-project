
#!/bin/bash

# Log file path
LOG_FILE="$(dirname "$0")/logs/logs-collection.log"
mkdir -p "$(dirname "$LOG_FILE")"

# Date and time
DATE=$(date '+%Y-%m-%d %H:%M:%S')

echo "================================"
echo "Linux System Health Monitoring"
echo "================================"

# CPU Usage
CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print 100-$8}' | cut -d. -f1)

# RAM Usage
RAM=$(free | grep Mem | awk '{printf "%.0f", ($3/$2)*100}')

# Disk Usage
DISK=$(df / | grep -v Filesystem | awk '{print $5}' | tr -d '%')

echo "Checking System Health..."

if [ "$CPU" -gt 80 ] || [ "$RAM" -gt 80 ] || [ "$DISK" -gt 90 ]; then
    MESSAGE="ALERT: High resource usage detected!"
else
    MESSAGE="OK: System is healthy."
fi

echo "$DATE | CPU: $CPU% | RAM: $RAM% | DISK: $DISK% | $MESSAGE" | tee -a "$LOG_FILE"

