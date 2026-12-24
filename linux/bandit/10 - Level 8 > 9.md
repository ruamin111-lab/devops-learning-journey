# Level 8 > 9

## Goal

Find the password in `data.txt` that appears only once.

## What I Did

I first tried using `cat`, `sort` and `uniq -c` to count how many times each line appeared.

I then changed `-c` to `-u` to display only the lines that appeared once. This gave me the password for the next level.

## Commands Used

**First attempt:**

``` bash 
cat data.txt | sort | uniq -c
```

**Final command:**

``` bash 
sort data.txt | uniq -u 
```

``` bash 
Password: [EjmOSvuAu7sGAHqHVcBDPirRe9T03kxl] 
```


## Explanation

- **`sort data.txt`** sorts the lines in the file alphabetically.
- **`|`** passes the output to the next command.
- **`uniq -c`** counts how many times each line appears.
- **`uniq -u`** displays only lines that occur once.

## What I Learned

I learned the difference between `uniq -c` and `uniq -u`, and why `sort` is needed before using `uniq` to identify repeated or unique lines.
