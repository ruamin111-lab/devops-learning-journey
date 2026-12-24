# Level 6 > 7

## Goal

Find a file somewhere on the server that meets these conditions:

- Owned by user `bandit7`
- Owned by group `bandit6`
- Exactly 33 bytes in size

## What I Did

I used the `find` command to search for a file matching the given conditions.

It took me a few attempts, but adding `-type f` helped me narrow down the search to regular files.

The command returned several permission errors, but I eventually found the file at `/var/lib/dpkg/info/bandit7.password`.

I then used `cat` to read the file and get the password for the next level.

## Commands Used

``` bash

bandit6@bandit:/$ find -size 33c -user bandit7 -group bandit6 -type f # the type -f option got me to solve it after trying a few times
find: ‘./root’: Permission denied
find: ‘./boot/efi’: Permission denied
find: ‘./boot/lost+found’: Permission denied
find: ‘./etc/stunnel’: Permission denied
find: ‘./etc/ssl/private’: Permission denied
find: ‘./etc/sudoers.d’: Permission denied
find: ‘./etc/polkit-1/rules.d’: Permission denied
find: ‘./etc/multipath’: Permission denied
find: ‘./etc/xinetd.d’: Permission denied
find: ‘./etc/credstore.encrypted’: Permission denied
find: ‘./etc/credstore’: Permission denied
find: ‘./home/bandit5/inhere’: Permission denied
find: ‘./home/drifter8/chroot’: Permission denied
find: ‘./home/leviathan0/.backup’: Permission denied
find: ‘./home/ubuntu’: Permission denied
find: ‘./home/leviathan4/.trash’: Permission denied
find: ‘./home/bandit31-git’: Permission denied
find: ‘./home/drifter6/data’: Permission denied
find: ‘./home/bandit27-git’: Permission denied
find: ‘./home/bandit29-git’: Permission denied
find: ‘./home/bandit30-git’: Permission denied
find: ‘./home/bandit28-git’: Permission denied
find: ‘./snap’: Permission denied
find: ‘./lost+found’: Permission denied
find: ‘./proc/tty/driver’: Permission denied
find: ‘./proc/1/task/1/fd’: Permission denied
find: ‘./proc/1/task/1/fdinfo’: Permission denied
find: ‘./proc/1/task/1/ns’: Permission denied
find: ‘./proc/1/fd’: Permission denied
find: ‘./proc/1/map_files’: Permission denied
find: ‘./proc/1/fdinfo’: Permission denied
find: ‘./proc/1/ns’: Permission denied
find: ‘./proc/2/task/2/fd’: Permission denied
find: ‘./proc/2/task/2/fdinfo’: Permission denied
find: ‘./proc/2/task/2/ns’: Permission denied
find: ‘./proc/2/fd’: Permission denied
find: ‘./proc/2/map_files’: Permission denied
find: ‘./proc/2/fdinfo’: Permission denied
find: ‘./proc/2/ns’: Permission denied
find: ‘./proc/120/task/120/fd/6’: No such file or directory
find: ‘./proc/120/task/120/fdinfo/6’: No such file or directory
find: ‘./proc/120/fd/5’: No such file or directory
find: ‘./proc/120/fdinfo/5’: No such file or directory
find: ‘./drifter/drifter14_src/axTLS’: Permission denied
find: ‘./tmp’: Permission denied
find: ‘./sys/kernel/tracing’: Permission denied
find: ‘./sys/kernel/debug’: Permission denied
find: ‘./sys/fs/pstore’: Permission denied
find: ‘./sys/fs/bpf’: Permission denied
find: ‘./dev/mqueue’: Permission denied
find: ‘./dev/shm’: Permission denied
find: ‘./manpage/manpage3-pw’: Permission denied
find: ‘./run/pam_pidns’: Permission denied
find: ‘./run/udisks2’: Permission denied
find: ‘./run/chrony’: Permission denied
find: ‘./run/user/11010’: Permission denied
find: ‘./run/user/11023’: Permission denied
find: ‘./run/user/11019’: Permission denied
find: ‘./run/user/11015’: Permission denied
find: ‘./run/user/11003’: Permission denied
find: ‘./run/user/8001’: Permission denied
find: ‘./run/user/16002’: Permission denied
find: ‘./run/user/11022’: Permission denied
find: ‘./run/user/11008’: Permission denied
find: ‘./run/user/11007’: Permission denied
find: ‘./run/user/11014’: Permission denied
find: ‘./run/user/11009’: Permission denied
find: ‘./run/user/11024’: Permission denied
find: ‘./run/user/11006/systemd/inaccessible/dir’: Permission denied
find: ‘./run/user/11002’: Permission denied
find: ‘./run/user/11001’: Permission denied
find: ‘./run/user/11004’: Permission denied
find: ‘./run/user/11013’: Permission denied
find: ‘./run/user/11000’: Permission denied
find: ‘./run/user/11005’: Permission denied
find: ‘./run/user/11012’: Permission denied
find: ‘./run/user/16001’: Permission denied
find: ‘./run/user/11011’: Permission denied
find: ‘./run/sudo’: Permission denied
find: ‘./run/screen/S-bandit19’: Permission denied
find: ‘./run/screen/S-bandit21’: Permission denied
find: ‘./run/screen/S-bandit0’: Permission denied
find: ‘./run/screen/S-bandit3’: Permission denied
find: ‘./run/screen/S-bandit2’: Permission denied
find: ‘./run/screen/S-bandit23’: Permission denied
find: ‘./run/screen/S-bandit25’: Permission denied
find: ‘./run/screen/S-bandit24’: Permission denied
find: ‘./run/screen/S-bandit15’: Permission denied
find: ‘./run/screen/S-leviathan5’: Permission denied
find: ‘./run/screen/S-bandit20’: Permission denied
find: ‘./run/multipath’: Permission denied
find: ‘./run/cryptsetup’: Permission denied
find: ‘./run/lock/lvm’: Permission denied
find: ‘./run/lvm’: Permission denied
find: ‘./run/cloud-init/share’: Permission denied
find: ‘./run/credentials/getty@tty1.service’: Permission denied
find: ‘./run/credentials/serial-getty@ttyS0.service’: Permission denied
find: ‘./run/credentials/systemd-networkd.service’: Permission denied
find: ‘./run/credentials/systemd-resolved.service’: Permission denied
find: ‘./run/credentials/systemd-journald.service’: Permission denied
find: ‘./run/systemd/ask-password-block’: Permission denied
find: ‘./run/systemd/inaccessible/dir’: Permission denied
find: ‘./var/spool/cron/crontabs’: Permission denied
find: ‘./var/spool/bandit24’: Permission denied
find: ‘./var/spool/rsyslog’: Permission denied
find: ‘./var/tmp’: Permission denied
find: ‘./var/log’: Permission denied
find: ‘./var/cache/apt/archives/partial’: Permission denied
find: ‘./var/cache/private’: Permission denied
find: ‘./var/cache/apparmor/f6da0254.0’: Permission denied
find: ‘./var/cache/apparmor/147ee081.0’: Permission denied
find: ‘./var/cache/ldconfig’: Permission denied
find: ‘./var/crash’: Permission denied
find: ‘./var/lib/udisks2’: Permission denied
find: ‘./var/lib/update-notifier/package-data-downloads/partial’: Permission denied
find: ‘./var/lib/amazon’: Permission denied
find: ‘./var/lib/apt/lists/partial’: Permission denied
find: ‘./var/lib/ubuntu-advantage/apt-esm/var/lib/apt/lists/partial’: Permission denied
find: ‘./var/lib/private’: Permission denied
find: ‘./var/lib/snapd/cookie’: Permission denied
find: ‘./var/lib/snapd/void’: Permission denied
find: ‘./var/lib/chrony’: Permission denied
./var/lib/dpkg/info/bandit7.password
bandit6@bandit:/$ cat ./var/lib/dpkg/info/bandit7.password
Bmnnvf82KzQlfxgAI2d1zYbr1u9pr3E3
```

## Explanation

- **`find`** searches for files and directories.
- **`-size 33c`** looks for files exactly 33 bytes in size.
- **`-user bandit7`** searches for files owned by `bandit7`.
- **`-group bandit6`** searches for files belonging to the `bandit6` group.
- **`-type f`** limits the search to regular files.
- **`cat`** displays the contents of the file.

## What I Learned

I learned how to use `find` with multiple conditions to locate a specific file.

I also learned that permission errors can appear when searching across the server, but the command can still return useful results.
