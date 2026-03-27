#!/bin/bash
# Program 8: To count the number of files with specific extensions in a directory

echo "Enter the directory path: "
read dir_path

if [ ! -d "$dir_path" ]; then
    echo "Directory '$dir_path' does not exist!"
    exit 1
fi

echo "Enter the file extension to count (e.g., txt, sh, py): "
read ext

count=$(find "$dir_path" -maxdepth 1 -name "*.$ext" -type f | wc -l)

echo ""
echo "Directory: $dir_path"
echo "Extension: .$ext"
echo "Number of .$ext files: $count"

if [ $count -gt 0 ]; then
    echo ""
    echo "Files found:"
    find "$dir_path" -maxdepth 1 -name "*.$ext" -type f -exec basename {} \;
fi
