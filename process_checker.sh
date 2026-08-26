#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <process_name>"
    exit 1
fi

PROCESS_NAME="$1"
REPORT_FILE="${PROCESS_NAME}_report.txt"

echo "PROCESS STATUS REPORT"
echo "Process Name: $PROCESS_NAME"
echo "Checked on:   $(date)"

if ! pgrep -x "$PROCESS_NAME" > /dev/null; then
    MSG="[STATUS] Process '$PROCESS_NAME' is NOT running."
    echo "$MSG"
   
    {
        echo "Process Status Report for: $PROCESS_NAME"
        echo "Timestamp: $(date)"
        echo "$MSG"
    } > "$REPORT_FILE"
    
    exit 0
fi

echo "[STATUS] Process '$PROCESS_NAME' is running."
echo ""
echo "Details:"


{
    echo "Process Status Report for: $PROCESS_NAME"
    echo "Timestamp: $(date)"
    echo "------------------------------------------"
    printf "%-10s %-10s %-10s\n" "PID" "CPU(%)" "MEM(%)"
    echo "------------------------------------------"
    
    ps -C "$PROCESS_NAME" -o pid,%cpu,%mem --no-headers | while read -r pid cpu mem; do
        printf "%-10s %-10s %-10s\n" "$pid" "$cpu" "$mem"
    done
} | tee "$REPORT_FILE"


