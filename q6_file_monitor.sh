#!/bin/bash
# Program 6: To monitor a file for changes and display a message when modified

echo "Enter the filename to monitor: "
read filename

if [ ! -f "$filename" ]; then
    echo "File '$filename' does not exist. Creating it..."
    touch "$filename"
fi

echo "Monitoring '$filename' for changes... (Press Ctrl+C to stop)"

# Store the initial modification time
last_mod=$(stat -c %Y "$filename" 2>/dev/null || stat -f %m "$filename" 2>/dev/null)

while true
do
    current_mod=$(stat -c %Y "$filename" 2>/dev/null || stat -f %m "$filename" 2>/dev/null)
    
    if [ "$current_mod" != "$last_mod" ]; then
        echo "[$(date '+%Y-%m-%d %H:%M:%S')] File '$filename' has been MODIFIED!"
        last_mod=$current_mod
    fi
    
    sleep 2
done
