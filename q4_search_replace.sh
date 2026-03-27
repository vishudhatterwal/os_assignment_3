#!/bin/bash
# Program 4: To search for a string in a file and replace it with another string

FILENAME="sample_data.txt"

# Create a sample file for demonstration
cat > $FILENAME << EOF
Good Morning
Welcome to Linux Administration
Linux servers are reliable
Learn Linux commands today
Administration is rewarding
EOF

echo "Original file contents:"
echo "========================"
cat $FILENAME
echo "========================"
echo ""

echo "Enter the string to search: "
read search_str

echo "Enter the replacement string: "
read replace_str

# Perform the replacement using sed
sed -i "s/$search_str/$replace_str/g" $FILENAME

echo ""
echo "Modified file contents:"
echo "========================"
cat $FILENAME
echo "========================"
echo "All occurrences of '$search_str' replaced with '$replace_str'."

# Clean up
rm -f $FILENAME
