# Fresh Install Guide

_A.k.a. Distro Hopping Guide_

The steps I follow to install a fresh GNU/Linux distro on my machine.

## Pre-Migration Steps

⚠️ Make sure to backup the files.

```bash
$ ./backup.sh
```

- Run Pika Backup “Home.”
- Keep a Fedora live USB ready for emergencies.
- Use a torrent to get the [Sway Spin live ISO][1].
- Verify the checksum: `sha256sum -c CHECKSUM`.
- Flash to a USB stick using Fedora Media Writer.

## During Live Install

- Check your password for typos before continuing.
- Encrypt the entire storage device using “Guided Mode.” It’s less hassle and less error-prone than manual partitioning.
- Stick with the defaults during installation. You can change the settings later.

## Bootstrap

💡️ Copy the backup files to `~/.config`, `~/.local`, and `~/.var`.

```bash
$ ./base.sh
```

[1]: https://fedoraproject.org/torrents/45/
