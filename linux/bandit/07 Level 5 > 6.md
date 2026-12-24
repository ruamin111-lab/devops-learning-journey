# Level 5 > 6

## Goal

Find a file inside the `inhere` directory that meets these conditions:

- Human-readable
- Exactly 1033 bytes
- Not executable

## What I Did

I used `du -a -b` to check the sizes of files and directories, then piped the output to `grep 1033` to narrow down the results.

This helped me find a file called `.file2` inside the `maybehere07` directory.

## Command Used

``` bash
du -a -b | grep 1033
```

## Explanation

- **`du`** checks disk usage.
- **`-a`** includes files as well as directories.
- **`-b`** displays sizes in bytes.
- **`|`** passes the output of one command to another.
- **`grep 1033`** filters lines containing `1033`.

## What I Learned

I learned how to combine `du` and `grep` using a pipe to search for files based on their size.
