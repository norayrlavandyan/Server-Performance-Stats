#!/bin/bash

echo "Total CPU usage: "
top -bn2 -d1 | grep "Cpu(s)" | tail -1 | sed 's/,/ /g' | awk '{for(i=1;i<=NF;i++) if($i=="id") print 100-$(i-1)}'

echo "Total memory usage (Free vs Used including percentage): "
free -m | awk 'NR==2 {printf "Used: %d MB (%.1f%%), Free: %d MB (%.1f%%)\n", $3, $3*100/$2, $4, $4*100/$2}'

echo "Total disk usage (Free vs Used including percentage): "
df -m / | awk 'NR==2 {printf "Used: %d MB (%.1f%%), Free: %d MB (%.1f%%)\n", $3, $3*100/$2, $4, $4*100/$2}'

echo "Top 5 processes by CPU usage: "
ps aux --sort=-%cpu | head -n 6

echo "Top 5 processes by memory usage: "
ps aux --sort=-%mem | head -n 6


