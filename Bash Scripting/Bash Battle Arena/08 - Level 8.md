# Level 8: Multi-File Searcher

## Mission

Create a script that searches for a specific word or phrase across all .log files in a directory and outputs the names of the files that contain the word or phrase.

## Bash Script

```bash
#!/bin/bash

grep -l "Application" *.log
```

## What I Learned

- Use* `grep` to search for a specific w*rd inside files.
- Learned that `-*` displays only the filenames containing the searched word.
- Learned the difference between `-l` and `-*`, as `-L` displays files that do not contain the searched word.
- Used `*.log` to search across multiple log files in the current directory.
- Learned that `grep` is case-sensitive by default.
- Used `touch` to create test log files.
- Used `echo` and `>` to add content to the log files.
- Practised running Bash scripts in VS Code using the terminal.
- Fixed an error caused by VS Code trying to run a PowerShell command inside Zsh.
- Tested the script using three log files and confirmed it displayed only the filenames containing the word `Application`.
