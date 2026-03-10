#LInux Multi-User Environment Setup & System MOnitoring
##Task 1 - Create a Group
Created a group called devp[s using the command:
groupadd.devops.
##Task 2 - Create Users 
Created 3 users:
dev1
dev2
dev3
Each User:
-Has a home directory
-Uses /bin/bash as the default shell
-Belongs to the devops group
##Task 3 - Shared Project Directory
Created the directory
/opt/devops-project
Set:
Owner:roots
Group:devops
Permissions were configured so only members of the devops group can access it and files inherit the devops
##Task 4 - File Permissions
Created the following files inside /opt/devops-project:
notes.txt
script.sh
Permissions:
notes.txt - group read/write
script.sh - group executable
##Task 5 - Process MOnitoring Script
Created a Bash SCript called process_monitor.sh
The Script:
-Displays the top CPU consuming processes
-Displays the total number of running processes
-Shows the current date and time
-Saves the output to /var/log/devops/process_report.log
##Task 6 -User Report Script
Created a bash script called user_report.sh
The Script:
-Counts total users in /etc/passwd
-Counts users with UID >= 1000
-Counts users using /bin/bash
-Saves the results to /var/log/devops/user_report.log
##Task 7 - Log directory
Created a directory:
/var/log/devops
Both Scripts store their logs in this directory.
##Task8 - CRon Automation
Configured a cron job to run process_monitor.sh every 5 minutes using cron tab
##Task 9 - Verification 
Verified:
-Users and groups
-Directory permissions
-File permissions
-Script execution
-Log file creation 
-Cron job scheduling
