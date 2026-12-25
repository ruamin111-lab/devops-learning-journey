#!/bin/bash

# This is a simple calculator script that performs basic arithmetic operations (addition, subtraction, multiplication, and division) on two numbers provided as arguments.

# Ask the user for two numbers
echo "Enter first number:"
read num1
echo "Enter second number:"
read num2

# Addition
echo $((num1 + num2))
# Subtraction
echo $((num1 - num2))
# Multiplication
echo $((num1 * num2))
# Division
if [ $num2 -eq 0 ]; then
    echo "Error: Cannot divide by zero"
else
    echo $((num1 / num2))
fi

