
#!/bin/bash



CPU_THRESHOLD=80
MEMORY_THRESHOLD=80
DISK_THRESHOLD=80

LOG_FILE="system-monitor.log"
exec > >(tee -a "$LOG_FILE") 2>&1

echo "================================="
echo "       SYSTEM HEALTH REPORT"
echo "================================="
echo "Date: $(date)"
echo
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d'.' -f1)
CPU_USAGE=$((100 - CPU_IDLE))

echo "CPU Usage: ${CPU_USAGE}%"

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then
    echo "WARNING: High CPU usage!"
else
    echo "CPU Status: HEALTHY"
fi

echo


MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

echo "Memory Usage: ${MEMORY_USAGE}%"

if [ "$MEMORY_USAGE" -gt "$MEMORY_THRESHOLD" ]; then
    echo "WARNING: High memory usage!"
else
    echo "Memory Status: HEALTHY"
fi

echo


DISK_USAGE=$(df / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    echo "WARNING: High disk usage!"
else
    echo "Disk Status: HEALTHY"
fi

echo

PROCESS_COUNT=$(ps -e --no-headers | wc -l)

echo "Running Processes: $PROCESS_COUNT"

echo
echo "=--------------------------------="
echo "       MONITORING COMPLETED"
echo "---=============================--"
