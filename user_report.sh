#!/bin/bash
LOG_DIR="/var/log/devops"
LOG_FILE="$LOG_DIR/user_report.log"
echo "User Report" > $LOG_FILE
echo "Date: $(date)" >> $LOG_FILE
echo "" >> $LOG_FILE
TOTAL_USERS=$(cat /etc/passwd | wc -l)
UID_USERS=$(awk -F: '$3 >= 1000 {count++} END {print count}' /etc/passwd)
BASH_USERS=$(grep "/bin/bash" /etc/passwd | wc -l)
echo "Total Users: $TOTAL_USERS" >> $LOG_FILE
echo "Users with UID >= 1000: $UID_USERS" >> $LOG_FILE
echo "Users using /bin/bash: $BASH_USERS" >> $LOG_FILE
