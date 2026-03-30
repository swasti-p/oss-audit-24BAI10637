#!/bin/bash
# Script 4: Log File Analyzer
# Author: Swasti Pandey | Reg No: 24BAI10637
# Course: Open Source Software
# Description: Reads a log file line by line, counts occurrences
#              of a keyword, prints matching lines, and retries
#              if the file is empty.
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error

# --- Accept command-line arguments ---
LOGFILE=$1                    # First argument: path to log file
KEYWORD=${2:-"error"}         # Second argument: keyword to search (default: "error")

COUNT=0       # Counter for keyword matches
RETRIES=3     # Maximum number of retries if the file is empty

echo "======================================================="
echo "         LOG FILE ANALYZER                             "
echo "======================================================="
echo ""

# --- Validate: check that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo "ERROR: No log file specified."
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Validate: check that the file actually exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "ERROR: File '$LOGFILE' not found."
    echo "Common log files on Linux:"
    echo "  /var/log/syslog       (Ubuntu/Debian)"
    echo "  /var/log/messages     (RHEL/Fedora)"
    echo "  /var/log/auth.log     (authentication events)"
    exit 1
fi

echo "Log File : $LOGFILE"
echo "Keyword  : '$KEYWORD'"
echo ""

# --- do-while style retry: keep trying if the file is empty ---
ATTEMPT=0
while [ "$ATTEMPT" -lt "$RETRIES" ]; do

    ATTEMPT=$((ATTEMPT + 1))   # Increment attempt counter

    # Check if the file is empty
    if [ ! -s "$LOGFILE" ]; then
        echo "WARNING: File is empty (attempt $ATTEMPT of $RETRIES). Retrying..."
        sleep 1    # Wait 1 second before retrying
        continue   # Go back to top of while loop
    fi

    # --- File is not empty — proceed to analyze ---
    echo "-------------------------------------------------------"
    echo "Scanning log file (attempt $ATTEMPT)..."
    echo "-------------------------------------------------------"
    echo ""

    # Reset count for this attempt
    COUNT=0

    # --- while read loop: read file line by line ---
    while IFS= read -r LINE; do

        # if-then: check if current line contains the keyword (case-insensitive)
        if echo "$LINE" | grep -iq "$KEYWORD"; then
            COUNT=$((COUNT + 1))    # Increment match counter
        fi

    done < "$LOGFILE"   # Redirect file content into the while loop

    # --- Print summary ---
    echo "  Keyword '$KEYWORD' found: $COUNT time(s) in '$LOGFILE'"
    echo ""

    # --- Print the last 5 lines that match the keyword ---
    echo "-------------------------------------------------------"
    echo "  Last 5 matching lines:"
    echo "-------------------------------------------------------"

    MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

    if [ -z "$MATCHES" ]; then
        echo "  (No matching lines found for keyword: '$KEYWORD')"
    else
        # Print each matching line with a line prefix
        echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
            echo "  >> $MATCH_LINE"
        done
    fi

    echo ""
    echo "======================================================="
    exit 0   # Success — exit the script

done

# --- If all retry attempts failed (file was always empty) ---
echo "ERROR: File '$LOGFILE' remained empty after $RETRIES attempts."
echo "Please check the file path or wait for log entries to be written."
exit 1
