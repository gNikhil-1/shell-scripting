#!/bin/bash
REPORT="system-report.txt"
{
echo -n "Current Date and Time : "
date
echo -n "Logged-in User        : "
whoami
echo -n "Hostname              : "
hostname
echo -n "Working Directory     : "
pwd
echo ""
echo "Available Disk Space:"
df -h .
echo ""
echo "Available Memory:"
free -h
echo ""
echo -n "System Uptime         : "
uptime -p
} | tee "$REPORT"
