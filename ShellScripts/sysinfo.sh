#!/bin/bash
# Author: Vihaan Parmar
# Roll Number: 2601730367
# Purpose: Display system information

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"

echo "Name: Vihaan Parmar"
echo "Roll Number: 2601730367"
echo "Date: $(date)"

echo ""
echo "---------- CPU INFORMATION ----------"
echo "CPU Model:"
lscpu | grep "Model name" | head -1

echo "Number of CPU Cores:"
lscpu | grep "^Core(s) per socket:"
lscpu | grep "^Socket(s):"

echo ""
echo "---------- MEMORY INFORMATION ----------"
free -h | awk 'NR==2 {
    print "Total Memory: " $2
    print "Used Memory: " $3
}'

echo ""
echo "---------- TOP 3 CPU PROCESSES ----------"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "======================================"
echo "Report generated successfully."
echo "======================================"
