# Server Performance Stats

A small Bash script that prints basic performance statistics of a Linux server.
It uses only standard tools (`top`, `free`, `df`, `ps`, `awk`, `sed`), so there is nothing to install.

This project is based on the [Server Stats](https://roadmap.sh/projects/server-stats) project from [roadmap.sh](https://roadmap.sh).

## What it shows

- Total CPU usage
- Total memory usage (used vs. free, with percentages)
- Total disk usage of the root filesystem `/` (used vs. free, with percentages)
- Top 5 processes by CPU usage
- Top 5 processes by memory usage

## Requirements

- A Linux system with Bash
- Standard tools: `top`, `free`, `df`, `ps`, `awk`, `sed`, `grep`, `head`

## Usage

Clone the repository and run the script:

```bash
git clone https://github.com/norayrlavandyan/Server-Performance-Stats.git
cd Server-Performance-Stats
chmod +x server-stats.sh
./server-stats.sh
```

No `sudo` is needed.

## Example output

```text
Total CPU usage:
0
Total memory usage (Free vs Used including percentage):
Used: 477 MB (6.2%), Free: 6974 MB (90.5%)
Total disk usage (Free vs Used including percentage):
Used: 4912 MB (0.5%), Free: 973662 MB (94.4%)
Top 5 processes by CPU usage:
USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root         186  0.2  0.7 2415608 59204 ?       Ssl  14:08   0:08 /usr/bin/containerd
root           1  0.0  0.1 165796 11268 ?        Ss   14:08   0:00 /sbin/init
...
Top 5 processes by memory usage:
USER         PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root         271  0.0  1.3 2464604 106700 ?      Ssl  14:08   0:01 /usr/bin/dockerd ...
...
```

(Output was shortened. Numbers depend on your system.)

## How it works

| Statistic | Command | How the value is calculated |
|---|---|---|
| CPU usage | `top -bn1` | `100 - idle`, where idle is the `id` value of the `%Cpu(s)` line |
| Memory | `free -m` | Used and free MB from the `Mem:` line; percentages are `value * 100 / total` |
| Disk | `df -m /` | Used and free MB of the root filesystem; percentages are `value * 100 / total` |
| Top processes | `ps aux --sort=-%cpu` / `--sort=-%mem` | `head -n 6` shows the header line plus the 5 top processes |

## Notes and limitations

- **CPU:** the first sample of `top -bn1` shows an average since boot, not the load of the last second. For a more accurate current value, use the second sample (`top -bn2 -d1` and take the last line).
- **Memory:** "free" memory does not include the buffer/cache that Linux can release at any time. The `available` column of `free -m` is a better measure of memory that applications can still use.
- **Disk:** percentages may not add up to exactly 100%, because ext4 reserves a part of the filesystem for root.
- **Portability:** the output format of `top` differs slightly between Linux distributions. The script was tested on Ubuntu (WSL2).

## Possible improvements

- Add OS version, uptime, load average, logged-in users
- Add failed login attempts
- Measure CPU over a one-second interval

## License

Free to use for learning purposes.
