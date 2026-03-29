#!/bin/bash
# Script 4: Log File Analyzer
# Author: sehaj_jain
# Usage: sudo ./script4_analyzer.sh /var/log/apache2/error.log

LOGFILE=$1
KEYWORD=${2:-"error"}
COUNT=0

# Check if file exists [cite: 405]
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File $LOGFILE not found."
    exit 1
fi

# Read file line by line [cite: 395, 408, 409]
while read -r LINE; do
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"

echo "------------------------------------------"
echo "Keyword '$KEYWORD' found $COUNT times in $LOGFILE"
echo "------------------------------------------"

# Print last 5 matching lines [cite: 415]
echo "Displaying last 5 matches:"
grep -i "$KEYWORD" "$LOGFILE" | tail -n 5
