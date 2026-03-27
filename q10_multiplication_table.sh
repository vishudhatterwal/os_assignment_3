#!/bin/bash
# Program 10: To generate and display the multiplication table for a given number

echo "Enter a number: "
read num

echo ""
echo "Multiplication Table for $num:"
echo "================================"
for (( i=1; i<=10; i++ ))
do
    result=$((num * i))
    echo "$num x $i = $result"
done
echo "================================"
