#!/bin/bash
# Program 1: To check if a specific process is running and display its PID

echo "Enter the process name to check: "
read process_name

pid=$(pgrep -x "$process_name")

if [ -n "$pid" ]; then
    echo "Process '$process_name' is running."
    echo "PID(s): $pid"
    echo ""
    echo "Process details:"
    ps -p $pid -o pid,user,comm,%cpu,%mem,start
else
    echo "Process '$process_name' is NOT running."
fi
