# Level 5: The Boss Battle - Combining Basics

**Mission:** Write a script that:

1. Creates a directory called `Battlefield`.
2. Creates three files inside `Battlefield` named `knight.txt`, `sorcerer.txt` and `rogue.txt`.
3. Checks if `knight.txt` exists and, if it does, moves it into a new directory called `Archive`.
4. Lists the contents of both `Battlefield` and `Archive`.

## Bash Script

```bash
#!/bin/bash

mkdir Battlefield
cd Battlefield
touch knight.txt sorcerer.txt rogue.txt
ls

mkdir Archive

if [[ -f knight.txt ]]; then
    mv knight.txt Archive/
else
    echo "no file found"
fi

ls
cd Archive
ls
```

## What I Learned

- Used `mkdir` to create directories and `touch` to create multiple files.
- Used `if` and `-f` to automatically check whether a file exists.
- Used `mv` to move a file into another directory.
- Learned how relative paths work when navigating directories.
- Learned that when I use `cd` inside a script, the script remains in that directory until I change it again.
- Used `ls` to list the contents of both directories.
- Tested my script in stages using Killercoda and corrected mistakes as I went along.
- Learned that running a script multiple times can cause errors if the directories already exist.
- Combined what I learned from the previous levels into one working Bash script.
