# Log Archive Tool (`log-archive`)

A CLI tool to archive and compress log files from a specified directory (such as `/var/log`) into a timestamped `.tar.gz` archive and record when each archive was created.

## Features

- Accepts a target log directory path as a command-line argument
- Compresses logs into a `.tar.gz` archive named with the date and time (`logs_archive_YYYYMMDD_HHMMSS.tar.gz`)
- Stores compressed archives in a dedicated archive directory
- Logs the date and time of each archive operation to a log file
- **Optional / Stretch ideas:** email notifications, uploading archives to a remote server or cloud storage, scheduled execution via `cron`

## Prerequisites

- A Linux / Unix-like environment with Bash
- Standard utilities (`tar`, `date`, `mkdir`, etc.)
- Read permissions on the target log directory (for example, `/var/log` often requires sufficient privileges)

## Usage

Make the script executable and run it with a log directory argument:

```bash
chmod +x log-archive
./log-archive /var/log
