#!/bin/bash

# Create a script that backs up all .txt files from one directory to another.
# Requirements:


# Prompt user for source directory
echo "enter the source directory:"
read source_dir

# create a backup directory with timestamp
backup_dir="backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$backup_dir"

# Copy all .txt files to the backup directory 
cp "$source_dir"/*.txt "$backup_dir"

file_count=$(ls "$backup_dir"/*.txt 2>/dev/null | wc -l)

# Display count of files backed up
echo "$file_count files backed up to $backup_dir."
