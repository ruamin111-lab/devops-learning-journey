# Level 2 > 3

## Goal
Find the password for the next level in a file called --spaces in this filename-- located in the home directory.

## What I did
I used ls -la to list the files in the directory and found a filename containing spaces.
I then used cat with backslashes (\) to read the file and find the password.

## Commands Used

``` bash
bandit2@bandit:~$ ls -la
total 24
-rw-r-----   1 bandit3 bandit2   33 Sep 26 21:53 --spaces in this filename--
drwxr-xr-x   2 root    root    4096 Sep 26 21:53 .
drwxr-xr-x 150 root    root    4096 Sep 26 21:56 ..
-rw-r--r--   1 root    root     220 Feb 13  2026 .bash_logout
-rw-r--r--   1 root    root    3851 Sep 26 21:38 .bashrc
-rw-r--r--   1 root    root     807 Feb 13  2026 .profile
bandit2@bandit:~$ cat ~/--spaces\ in\ this\ filename-- 
7ZZ2LFrykP2zEyvBl4m3clcL7tGYJPME
```

## Explanation

- ls -la lists all files, including hidden files, with detailed information.
- cat displays the contents of a file.
- ~ represents the home directory.
- \ before each space tells Bash to treat the space as part of the filename rather than separating arguments.
What I Learned
I learned how to access files with spaces in their names by using backslashes to escape the spaces.

## What I Learned
I learned how to access files with spaces in their names by using backslashes to escape the spaces.


