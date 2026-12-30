# Level 4: File Manipulation

**Mission:** Write a script that copies all `.txt` files from the `Arena` directory into a new directory called `Backup`.

## Bash Script

```bash
#!/bin/bash

mkdir Backup
cp Arena/*.txt Backup/
```

## What I Learn*d

- Used `mkdir` to create a back*p directory.
- Used `cp` to copy f*les from one directory to another.*- Learned how to specify source and destination paths.
- Used the `*` wildcard to copy all `.txt` files without typing each filename individually.
- Learned the difference between absolute and relative paths.
- Used `ls` to verify that the files had been copied successfully.
- Learned how to make my script shorter and more efficient by using wildcards.
