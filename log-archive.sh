#!/bin/bash

# 1. Exactly one argument is required
if [ $# -ne 1 ]; then
    echo "Usage: $0 <log-directory>"
    exit 1
fi

SRC="$1"

# 2. The argument must be an existing directory
if [ ! -d "$SRC" ]; then
    echo "Error: '$SRC' is not a directory or does not exist"
    exit 1
fi

# 3. Prepare destination and archive name
DEST="$HOME/roadmap_projects/archives"
mkdir -p "$DEST"

STAMP=$(date +%Y%m%d_%H%M%S)
ARCHIVE="$DEST/logs_archive_$STAMP.tar.gz"

# 4. Create archive and log the result
if tar -czf "$ARCHIVE" -C "$SRC" .; then
    echo "$(date '+%Y-%m-%d %H:%M:%S') archived $SRC -> $ARCHIVE" >> "$DEST/archive.log"
    echo "Archive created: $ARCHIVE"
else
    echo "Error: archiving failed" >&2
    exit 1
fi
