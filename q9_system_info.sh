#!/bin/bash
# Program 9: To display system information

echo "========================================="
echo "         SYSTEM INFORMATION              "
echo "========================================="
echo ""

echo "Hostname      : $(hostname)"
echo ""

echo "OS Version    : $(cat /etc/os-release 2>/dev/null | grep PRETTY_NAME | cut -d= -f2 | tr -d '"' || uname -o)"
echo ""

echo "Kernel Version: $(uname -r)"
echo ""

echo "Architecture  : $(uname -m)"
echo ""

echo "System Uptime : $(uptime -p 2>/dev/null || uptime)"
echo ""

echo "Current User  : $(whoami)"
echo ""

echo "Date & Time   : $(date)"
echo ""

echo "========================================="
echo "         MEMORY INFORMATION              "
echo "========================================="
free -h 2>/dev/null || echo "Memory info not available"
echo ""

echo "========================================="
echo "         CPU INFORMATION                 "
echo "========================================="
echo "CPU Model     : $(grep 'model name' /proc/cpuinfo 2>/dev/null | head -1 | cut -d: -f2 | xargs || sysctl -n machdep.cpu.brand_string 2>/dev/null || echo 'N/A')"
echo "CPU Cores     : $(nproc 2>/dev/null || echo 'N/A')"
