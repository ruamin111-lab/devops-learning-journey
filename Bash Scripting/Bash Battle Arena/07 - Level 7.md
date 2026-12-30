# Level 7: File Sorting Script

## Mission

Write a script that sorts all .txt files in a directory by their size, from smallest to largest, and displays the sorted list.

## Bash Script

```bash
#!/bin/bash

ls -Sr *.txt
```

## What I Learned

- Use* `ls` to list files in a directory
- Learned that `-S` sorts files b* size, starting with the largest.
* Used `-r` to reverse the order so*the smallest files appear first.
-*Used `*.txt` to select only files ending in `.txt`.
- Learned that Linux commands are case-sensitive, so`-S` and `-s` do different things.*- Used `touch` to create test files and `echo` to add content to them
- Learned that `>` writes content to a file and overwrites any existing content.
- Practised running Bash scripts in VS Code using the terminal.
- Fixed an error caused by running the script from the wrong directory.
- Learned that the script needs matching `.txt` files in the current directory to work.
- Tested the script with files of different sizes and confirmed they were displayed from smallest to largest.
