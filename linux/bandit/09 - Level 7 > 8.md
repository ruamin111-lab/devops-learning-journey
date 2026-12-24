# Level 7 > 8

## Goal

Find the password for the next level in `data.txt`, next to the word `millionth`.

## What I Did

I used `cat` to read the contents of `data.txt` and piped the output to `grep` to search for the word `millionth`.

This returned the line containing the password for the next level.

## Commands Used

``` bash 
cat data.txt | grep millionth
millionth	VR1ljMayciFxbnUokuQmJFw6QC9VKtub
```

## Explanation

- **`cat data.txt`** reads the contents of the file.
- **`|`** passes the output of `cat` to the next command.
- **`grep millionth`** searches for lines containing the word `millionth`.
- **`exit`** closes the SSH session.

## What I Learned

I learned how to combine `cat` and `grep` using a pipe (`|`) to find specific information inside a file without having to read through everything.
