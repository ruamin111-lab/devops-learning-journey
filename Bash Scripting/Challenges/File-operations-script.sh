#!/bin/bash

# Challenge 2: File Operations
# Create a directory and text file, write the current date,
# and display the file contents.

mkdir -p bash_demo
cd bash_demo
touch demo.txt
echo "This file was created by a Bash script on $(date)" > demo.txt
cat demo.txt
