#!/bin/bash
# Author: Nazmul Hussain
# Roll Number: 2601060197
# Purpose: Display Linux system information

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="

echo "Date and Time:"
date

echo ""
echo "Operating System:"
cat /etc/os-release | grep PRETTY_NAME

echo ""
echo "Kernel Version:"
uname -r

echo ""
echo "CPU Information:"
lscpu | grep -E 'Model name|CPU\(s\)|Core\(s\) per socket'

echo ""
echo "Memory Information:"
free -h

echo ""
echo "Disk Usage:"
df -h /

echo "=================================="
echo "       REPORT COMPLETED"
echo "=================================="