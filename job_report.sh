#!/bin/bash

# 1. Check the input file
if [ ! -f "$1" ] || [ ! -r "$1" ]; then
    echo "Input file required"
    exit 1
fi

# 2. Create the reports directory
mkdir -p reports
report="reports/successful_users.txt"

# 3. Save successful users: sorted, no duplicates
awk '$3 == "OK" { print $1 }' "$1" | sort -u > "$report"

# 4. Set permissions and print the number of users
chmod 640 "$report"
count=$(wc -l < "$report")
echo "Successful users: $count"
