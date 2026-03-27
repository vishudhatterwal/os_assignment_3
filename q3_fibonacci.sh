#!/bin/bash
# Program 3: To generate the Fibonacci sequence up to n terms

echo "Enter the number of terms (n): "
read n

a=0
b=1

echo "Fibonacci sequence up to $n terms:"
for (( i=1; i<=n; i++ ))
do
    echo -n "$a "
    temp=$((a + b))
    a=$b
    b=$temp
done
echo ""
