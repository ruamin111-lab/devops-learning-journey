# Level 3: Conditional Statements

**Mission:** Write a script that checks if a file named `hero.txt` exists in the Arena directory. If it does, print "Hero found!"; otherwise, print "Hero missing!".

## Bash Script

```bash
#!/bin/bash

if [[ -f "Arena/hero.txt" ]]; then
    echo "Hero found!"
else
    echo "Hero missing!"
fi
```

## What I Learned

- Used an `if` statement to check a condition.
- Used `-f` to check whether a regular file exists.
- Used `else` to handle the condition when the file doesn't exist.
- Used `fi` to close the conditional statement.
- Learned how to check for files inside a specific directory using a relative path.
