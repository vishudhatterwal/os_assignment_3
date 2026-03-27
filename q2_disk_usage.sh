#!/bin/bash
# Program 2: To display the disk usage of the home directory in human-readable format

echo "Disk Usage of Home Directory ($HOME):"
echo "======================================="
du -sh $HOME 2>/dev/null
echo ""
echo "Breakdown of subdirectories:"
echo "======================================="
du -h --max-depth=1 $HOME 2>/dev/null | sort -rh
echo ""
echo "Overall Disk Usage:"
echo "======================================="
df -h $HOME
