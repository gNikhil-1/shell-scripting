#!/bin/bash

if [ $# -lt 1 ]; then
    echo "Error: Please provide a username as an argument."
    echo "Usage: $0 <username>"
    exit 1
fi

TARGET_USER="$1"
REPORT_FILE="user_report_$(date +%Y%m%d_%H%M%S).txt"
{
echo "1. All users currently logged in:"
who | awk '{print $1}' | sort -u
echo -e "\n2. Login time of each user:"
who | awk '{print "User: " $1 "\t| Terminal: " $2 "\t| Login Time: " $3 " " $4}'

echo -e "\n3. Total Logged-In Users : "
who | wc -l

echo -e "\n4. Status for '$TARGET_USER'    : "
if who | awk '{print $1}' | grep -qw "$TARGET_USER"; then
    echo "Logged In"
else
    echo "Not Logged In"
fi
echo -e "\n5. The last 10 user logins:"
last -n 10

echo -e "\n6. Unique Users in Log   : "
last | awk 'NR>1 && $1!="" && $1!="wtmp" && $1!="reboot" {print $1}' | sort -u | wc -l
} | tee "$REPORT_FILE"
