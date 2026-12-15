#!/bin/bash
q
echo "================================="
echo "     DEVOPS SERVER HEALTH CHECK  "
echo "================================="

echo ""
echo "1. HOSTNAME"
hostname

echo ""
echo "2. CURRENT USER"
whoami

echo ""
echo "3. SYSTEM UPTIME"
uptime

echo ""
echo "4. MEMORY USAGE"
free -h

echo ""
echo "5. DISK USAGE"
df -h /

echo ""
echo "6. TOP CPU CONSUMING PROCESSES"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6

echo ""
echo "7. TOP MEMORY CONSUMING PROCESSES"
ps -eo pid,comm,%mem --sort=%mem | head -n 6

echo ""
echo "===================================="
echo "           HEALTH CHECK COMPLETE"
echo "===================================="

