# Level 7: File Sorting Script

## Mission

Write a script that sorts all .txt files in a directory by their size, from smallest to largest, and displays the sorted list.

## Bash Script

```bash
#!/bin/bash

ls -Sr *.txt
```

## What I Learned

- Use* `ls` to list files in a directory*
- Learned that `-S` sorts files b* size, starting with the largest.
* Used `-r` to reverse the order so*the smallest files appear first.
-*Used `*.txt` to select only files *nding in `.txt`.
- Learned that Li*ux commands are case-sensitive, so*`-S` and `-s` do different things.*- Used `touch` to create test file* and `echo` to add content to them*
- Learned that `>`*writes content to a file and overw*ites any existing content.
- Pract*sed running Bash scripts in VS Cod* using the terminal.
- Fixed an er*or caused by running the script fr*m the wrong directory.
- Learned t*at the script needs matching `.txt* files in the current directory to*work.
- Tested the script with fil*s of different sizes and confirmed*they were displayed from smallest *o largest.
