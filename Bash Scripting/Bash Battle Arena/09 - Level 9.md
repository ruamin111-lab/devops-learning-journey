# Level 9: Script to Monitor Directory Changes

## Mission

Write a script that monitors a directory for any changes (file creation, modification, or deletion) and logs the changes with a timestamp.

## My Solution

I used the `inotifywait` command to monitor a directory called `monitor_test`.

```bash
#!/bin/bash

inotifywait -m --timefmt '%Y-%m-%d %H:%M:%S' -e create --format '%T %f' monitor_test/
```

## How It Works

- `inotifywait` - Monitors filesystem events.
- `-m` - Keeps monitoring continuously instead of stopping after one event.
- `--timefmt '%Y-%m-%d %H:%M:%S'` - Formats the date and time.
- `-e create` - Detects when a new file or directory is created.
- `--format '%T %f'` - Displays the timestamp and filename.
- `monitor_test/` - The directory being monitored.

## Testing the Script

I ran the script using:

```bash
bash "Level 9.sh"
```

In another terminal, I created a new file inside the monitored directory:

```bash
touch monitor_test/warrior.txt
```

### Output

```text
Setting up watches.
Watches established.
2026-12-31 13:19:59 warrior.txt
```

The script successfully detected the new file and displayed the timestamp and filename.

## Problems I Encountered

This challenge took me a while because I hadn't used `inotifywait` before.

### 1. Understanding the Man Page

I initially struggled to find the correct options because the manual contained a lot of information.

I used:

```bash
man inotifywait
```

I learned how to search within the manual using `/EVENTS` and navigate between matches using `n`.

This helped me find the `create` event and understand how `-e` works.

I also discovered that `%T` displays the timestamp and `%f` displays the filename.

### 2. Formatting the Output

At first, I was only displaying the timestamp.

I learned that I needed to combine `%T` and `%f` inside quotes:

```bash
--format '%T %f'
```

The quotes keep the timestamp and filename format together as one argument.

### 3. Creating Files in the Wrong Location

This was the main issue I encountered.

Initially, I ran:

```bash
touch event.txt monitor_test/
```

I thought this would create `event.txt` inside `monitor_test`, but it actually created the file in my current directory and updated the directory's timestamp.

Because my script was monitoring creation events inside `monitor_test`, it didn't detect the new file.

I eventually realised the problem wasn't my script, but where I was creating the file.

I fixed this by creating the file directly inside the monitored directory:

```bash
touch monitor_test/warrior.txt
```

After that, the script worked as expected.

**What I learned:** The location where a file is created matters. I now understand that `touch event.txt monitor_test/` and `touch monitor_test/event.txt` do two different things.

## What I Learned

- How to monitor filesystem events using `inotifywait`.
- How to use `-e create` to detect newly created files and directories.
- How to customise output using timestamps and filenames.
- Why quotes are important when passing arguments containing spaces.
- How to navigate Linux man pages to find unfamiliar commands and options.
- Why understanding file paths is important when working with directories.

## Reflection

This was probably one of the toughest Bash Battle Arena challenges I've completed so far.

I spent quite a bit of time understanding the command and figuring out why the script wasn't working.

The biggest lesson was that my script wasn't necessarily wrong. I was creating files in the wrong location.

Once I understood that, everything made sense.

I'm also getting more comfortable using Linux man pages rather than relying on remembering every command.
