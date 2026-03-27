#!/bin/bash
# Program 7: To read numbers from a file, sort them, and save to another file

INPUT_FILE="numbers_input.txt"
OUTPUT_FILE="numbers_sorted.txt"

# Create a sample input file with unsorted numbers
cat > $INPUT_FILE << EOF
72
18
95
7
53
31
64
4
86
41
EOF

echo "Contents of input file ($INPUT_FILE):"
echo "========================"
cat $INPUT_FILE
echo "========================"
echo ""

# Sort the numbers in ascending order and save to output file
sort -n $INPUT_FILE > $OUTPUT_FILE

echo "Sorted numbers saved to '$OUTPUT_FILE':"
echo "========================"
cat $OUTPUT_FILE
echo "========================"

# Clean up
rm -f $INPUT_FILE $OUTPUT_FILE
