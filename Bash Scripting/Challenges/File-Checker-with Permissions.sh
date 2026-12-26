#!/bin/bash

# Create a script that checks if a file exists and displays it's permissions.
# Requirements:
# - Prompt user for a filename
# - Check if the file exists
# - If it exists, check if it's readable, writable, and executable
# - Display appropriate messages for each permission

echo "Enter the filename to check:"
read filename
if [ -f  "$filename" ]; then
    echo "File $filename exists."
    if [ -r "$filename" ]; then
    echo "The file is readable."
    else
    echo "The file is not readable."
    fi

    if [ -w "$filename" ]; then
    echo "The file is writable."
    else 
    echo "the file is not writable."
    fi

    if [ -x "$filename" ]; then
    echo "The file is executable."
    else
    echo "The file is not executable."
    fi
    
else
echo "the file $filename does not exist."
fi
