#!/bin/bash
# Program 5: To check whether a given string or number is a palindrome

echo "Enter a string or number: "
read input

# Reverse the input
reversed=$(echo "$input" | rev)

if [ "$input" == "$reversed" ]; then
    echo "'$input' is a Palindrome."
else
    echo "'$input' is NOT a Palindrome."
fi
