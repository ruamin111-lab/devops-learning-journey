# Level 3 > 4

## Goal

Find the hidden file inside the `inhere` directory and read it to get the password for the next level.

## What I Did

I went into the `inhere` directory and used `ls -la` to display all files, including hidden ones.

I found a hidden file called `...Hiding-From-You` and used `cat` to read its contents.

## Commands Used

``` bash 
bandit3@bandit:~/inhere$ ls -la
total 12
drwxr-xr-x 2 root    root    4096 Sep 26 21:53 .
drwxr-xr-x 3 root    root    4096 Sep 26 21:53 ..
-rw-r----- 1 bandit4 bandit3   33 Sep 26 21:53 ...Hiding-From-You
bandit3@bandit:~/inhere$ cat ...Hiding-From-You 
xzTXq1rDJQVVAzdv5cHq1TQytTWufAMq
```

## Explanation

- **`ls -la`** shows all files, including hidden ones, along with their permissions and other details.
- **`cat`** displays the contents of a file.
- **`.`** Files beginning with a dot are hidden in Linux and won't normally appear when using `ls`.

## What I Learned

I learned how to find hidden files in Linux using `ls -la` and read their contents using `cat`.
