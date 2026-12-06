#!/bin/bash

echo "======================================"
echo "   CLOUD SERVER HEALTH REPORT"
echo "======================================"
echo "User: $(whoami)"
echo "Date: $(date)"
echo "--------------------------------------"
echo "1. Disk Space:"
df -h | grep "/$"
echo "--------------------------------------"
echo "2. RAM Usage:"
free -h | grep "Mem:"
echo "--------------------------------------"
echo "3. Nginx Web Server Status:"
systemctl is-active nginx
echo "======================================"
