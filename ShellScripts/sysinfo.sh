#!/bin/bash
# Author: Shagun Chaudhary (Roll No: YOUR_ROLL_NO)
# Description: Generates a formatted system information report.

echo "========================================"
echo "SYSTEM INFORMATION REPORT"
echo "Name: Shagun Chaudhary | Roll No: YOUR_ROLL_NO"
echo "Date: $(date)"
echo "========================================"

echo ""
echo "--- CPU Model & Number of Cores ---"
if command -v lscpu >/dev/null 2>&1; then
    lscpu | grep -E "Model name|CPU\(s\):"
else
    CPU_MODEL=$(grep -m1 "model name" /proc/cpuinfo | cut -d':' -f2 | xargs)
    CPU_CORES=$(grep -c "^processor" /proc/cpuinfo)
    echo "Model name: $CPU_MODEL"
    echo "CPU(s):     $CPU_CORES"
fi

echo ""
echo "--- Total & Used Memory ---"
if command -v free >/dev/null 2>&1; then
    free -h | awk '/^Mem:/ {print "Total Memory: " $2 " | Used Memory: " $3}'
else
    awk '/MemTotal/ {t=$2} /MemFree/ {a=$2} END {printf "Total Memory: %.2f Gi | Used Memory: %.2f Gi\n", t/1048576, (t-a)/1048576}' /proc/meminfo
fi

echo ""
echo "--- Top 3 Processes by CPU Usage ---"
ps aux | sort -nrk 3 | head -n 3

echo ""
echo "========================================"
echo "Report generated successfully"
echo "========================================"
