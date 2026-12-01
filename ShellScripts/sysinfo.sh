#!/bin/bash
# Author: Manav (Roll No: 2601730375)
# Description: Generates a formatted system information report.

set -euo pipefail

STUDENT_NAME="Manav"
ROLL_NO="2601730375"
CURRENT_DATE="$(date)"

# Extract CPU model and core count using lscpu (with /proc/cpuinfo fallback)
CPU_MODEL="$(lscpu 2>/dev/null | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
if [ -z "$CPU_MODEL" ] && [ -r /proc/cpuinfo ]; then
    CPU_MODEL="$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)"
fi
CPU_CORES="$(lscpu 2>/dev/null | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')"
if [ -z "$CPU_CORES" ]; then
    CPU_CORES="$(nproc 2>/dev/null || echo 'Unknown')"
fi

# Extract total and used memory using free -h and awk
MEM_TOTAL="$(free -h | awk '/^Mem:/ {print $2}')"
MEM_USED="$(free -h | awk '/^Mem:/ {print $3}')"

echo "============================================================"
echo "System Information Report | $STUDENT_NAME | Roll No: $ROLL_NO | $CURRENT_DATE"
echo "============================================================"
echo "CPU Model     : ${CPU_MODEL:-Unknown}"
echo "CPU Cores     : ${CPU_CORES:-Unknown}"
echo "Total Memory  : ${MEM_TOTAL:-Unknown}"
echo "Used Memory   : ${MEM_USED:-Unknown}"
echo ""
echo "Top 3 Processes by CPU Usage:"
printf "%-8s %-12s %-6s %-6s %s\n" "PID" "USER" "%CPU" "%MEM" "COMMAND"
ps -eo pid,user,%cpu,%mem,comm --no-headers | sort -k3 -nr | head -n 3 | \
    awk '{printf "%-8s %-12s %-6s %-6s %s\n", $1, $2, $3, $4, $5}'
echo "============================================================"
echo "Report generated successfully."
