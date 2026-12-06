# Quickstall

A Bash script for updating a Kali Linux system and installing a selected Kali metapackage.

> **Caution:** Quickstall runs system-level package operations, including a full upgrade and package installation. Review the script before running it, and back up important data.

## Features

- Updates package lists and upgrades installed packages
- Removes unused packages and cleans the package cache
- Checks available disk space
- Installs a selected Kali metapackage

## Requirements

- Kali Linux
- Bash and `apt`
- Internet access
- `sudo` privileges or a root shell
- Sufficient free disk space for the selected package and its dependencies

## Installation and use

```bash
git clone https://github.com/S1aX0r/quickstall.git
cd quickstall
chmod +x quickstall.sh
./quickstall.sh
```
