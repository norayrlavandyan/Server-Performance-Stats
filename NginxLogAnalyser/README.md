# Nginx Log Analyser

A command-line Bash script to parse Nginx combined access logs and report frequency statistics for key traffic fields.

## Features

- **Top 5 IP addresses** with the most requests
- **Top 5 most requested paths**
- **Top 5 response status codes**
- **Top 5 user agents**
- Input validation for required arguments and file existence/readability
- **Optional / Stretch ideas:** alternative implementations using `grep` and `sed` instead of `awk`

## Prerequisites

- A Linux / Unix-like environment with Bash
- Standard text-processing utilities (`awk`, `sort`, `uniq`, `head`, plus `grep` or `sed` for alternative approaches)
- Read access to an Nginx access log file

## Usage

Make the script executable and pass the log file path as an argument:

```bash
chmod +x nginx-log-analyser.sh
./nginx-log-analyser.sh nginx.log
```

## Example Output

```text
Top 5 IP addresses with the most requests:
178.128.94.113 - 1087 requests
142.93.136.176 - 1087 requests
138.68.248.85 - 1087 requests
159.89.185.30 - 1086 requests
86.134.118.70 - 277 requests

Top 5 most requested paths:
/v1-health - 4560 requests
/ - 270 requests
/v1-me - 232 requests
/v1-list-workspaces - 127 requests
/v1-list-timezone-teams - 75 requests

Top 5 response status codes:
200 - 5740 requests
404 - 937 requests
304 - 621 requests
400 - 260 requests
403 - 23 requests

Top 5 user agents:
...
```

## Notes

- Avoid committing raw log files (such as `nginx.log`) to Git; add them to `.gitignore`.
- Log line formatting assumptions depend on standard Nginx combined access log structure.
