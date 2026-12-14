# Server Performance Stats (`server-stats.sh`)

A lightweight Bash script to analyse basic Linux server performance metrics from the command line.

## Features

- **Total CPU usage**
- **Total memory usage** (Free vs. Used, including percentage)
- **Total disk usage** (Free vs. Used, including percentage)
- **Top 5 processes by CPU usage**
- **Top 5 processes by memory usage**
- **Optional / Stretch metrics** (e.g., OS version, uptime, load average, logged-in users, failed login attempts)

## Prerequisites

- A Linux environment with a Bash shell (`#!/bin/bash`)
- Standard CLI utilities (`awk`, `ps`, `df`, `free`, `uptime`, `uname`, etc.)

## Usage

Make the script executable and run it:

```bash
chmod +x server-stats.sh
./server-stats.sh
