# Level 1 > 2

## Goal

The password for the next level is stored in a file called - located in the home directory

## What I did:

``` bash
bandit1@bandit:~$ cat ~/-
PK8fYLZg2hnHSz83plBL1iEPKdD3QToB
bandit1@bandit:~$
```

## Explanation

- cat displays the contents of a file.
- ~ represents the home directory.
- / separates the directory from the filename.
- \- is the actual filename.
Using cat - on its own would make cat read from standard input instead of opening the file.
By using cat ~/-, I specified the file's path so Linux could read it correctly.

## What I Learned
I learned how to access files with unusual names, especially filenames containing a hyphen (-).
