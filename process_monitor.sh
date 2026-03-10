#!/bin/bash
LOG_DIR="/var/log/devops"
LOG_FILE="$LOG_DIR/process_report.log"
echo "System Process Report" > $LOG_FILE
echo "Date: $(date)" >> $LOG_FILE
echo "" >> $LOG_FILE
echo "TOP CPU Processes" >> $LOG_FILE
echo "-----------------" >> $LOG_FILE
ps aux --sort=-%cpu | head -n 6 >> $LOG_FILE
echo "" >> $LOG_FILE
TOTAL=$(ps -e | wc -l)
echo "Total Running Processes: $TOTAL" >> $LOG_FILE

