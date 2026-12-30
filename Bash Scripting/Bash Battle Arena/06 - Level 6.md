# Level 6: Argument Parsing

## Mission

Write a script that accepts a filename as an argument and prints the number of lines in that file. If no filename is provided, display a message saying 'No file provided'.

## Bash Script

```bash
#!/bin/bash

if [ $# -eq 0 ]; then
    echo "No file provided"
else
    wc -l "$1"
fi
```

## What I Learned

- Learned how to pass a filename as an argument when running a Bash script.
- Used `$#` to check how many arguments were provided.
- Used `-eq 0` to check if no arguments were given.
- Used `$1` to access the first argument, which is the filename.
- Used `wc -l` to count the number of lines in a file.
- Used `if` and `else` to handle different conditions.
- Learned why double quotes around `"$1"` are important when working with filenames containing spaces.
- Practised combining command-line arguments and conditional statements in one script.
