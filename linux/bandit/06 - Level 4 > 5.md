# Level 4 > 5

## Goal

The password for the next level is stored in the only human-readable file in the inhere directory. Tip: if your terminal is messed up, try the “reset” command.

## What I Did

I found a file called `-file07` inside the `inhere` directory.

I used the `cat` command to read its contents and get the password.

## Command Used

``` bash
bandit4@bandit:~/inhere$ cat ~/inhere/-file07
6C7h9GD8M6ai5nr7wo1RonrzFjj9yIrG
bandit4@bandit:~/inhere$ 
```

## Explanation

- **`cat`** displays the contents of a file.
- **`~`** represents the home directory.
- **`/inhere/`** is the directory containing the file.
- **`-file07`** is the filename.
- **`find`** . -type f -size 1033c searches for regular files that are exactly 1033 bytes.
- **`! -executable`** filters out files that have executable permissions for the current user.
- **`-exec file {} \;`** runs the file command on each file found to identify its type.
- **`grep text`** filters the output to show lines containing the word text, helping identify human-readable files.


Using the full path allowed me to read the file even though its name starts with a hyphen (`-`).

## What I Learned

I learned how to read files with unusual names using their full path.
