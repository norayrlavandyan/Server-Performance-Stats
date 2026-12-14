#!/bin/bash

# 1. Exactly one argument is required
if [ $# -ne 1 ]; then
    echo "Usage: $0 <log-file>"
    exit 1
fi

SRC="$1"

# 2. The argument must be an existing directory
if  [ ! -r "$SRC" ] || [ ! -f "$SRC" ];  then
    echo "Error: '$SRC' is not a readable file or does not exist"
    exit 1
fi

echo "Top 5 IP addresses with the most requests: "
awk '{print $1}' $SRC  | sort | uniq -c | sort -nr | head -n 5 | awk '{print $2 " - " $1 " requests"}'

echo "Top 5 most requested paths: "
awk -F'"' '{print $2}' $SRC | awk '{print $2}' | sort | uniq -c | sort -nr | head -n 5 | awk '{print $2 " - " $1 " requests"}'


echo "Top 5 response status codes: "
awk -F'"' '{print $3}' $SRC | awk '{print $1}' | sort | uniq -c | sort -nr | head -n 5 | awk '{print $2 " - " $1 " requests"}'

echo "Top 5 user agents: "
awk -F'"' '{print $6}' "$SRC" | sort | uniq -c | sort -nr | head -n 5 | awk '{
    count = $1
    $1 = ""
    sub(/^[[:space:]]+/, "")
    print $0 " - " count " requests"
}'
