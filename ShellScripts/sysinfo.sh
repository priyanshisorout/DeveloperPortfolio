
#!/bin/bash

# Author: Priyanshi
# Purpose: Generate a system information report

NAME="Priyanshi"
ROLL_NUMBER="2601010227"

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="
echo "Name: $NAME"
echo "Roll Number: $ROLL_NUMBER"
echo "Date: $(date)"
echo "------------------------------------------"

# CPU Information
CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(lscpu | awk -F: '/^Core\(s\) per socket:/ {gsub(/ /, "", $2); cores=$2} /^Socket\(s\):/ {gsub(/ /, "", $2); sockets=$2} END {print cores * sockets}')

echo "CPU Model: $CPU_MODEL"
echo "CPU Cores: $CPU_CORES"

# Memory Information
echo ""
echo "Memory Information:"
free -h | awk '/^Mem:/ {print "Total Memory: " $2 "\nUsed Memory: " $3}'

# Top 3 Processes by CPU Usage
echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4

echo "------------------------------------------"
echo "Report generated successfully."
echo "=========================================="
