#!/bin/bash
# =============================================================
# Script 4: Log File Analyzer
# Author      : Deshna Jain
# Reg. Number : 24BCY10158
# Course      : Open Source Software
# Description : Reads a log file line by line, counts occurrences
#               of a keyword, and prints a summary. Supports
#               command-line arguments for file and keyword.
# Usage       : ./script4_log_analyzer.sh <logfile> [keyword]
# Example     : ./script4_log_analyzer.sh /var/log/syslog error
# =============================================================

# --- Accept command-line arguments ---
# $1 = path to the log file (required)
# $2 = keyword to search for (optional; defaults to "error")
LOGFILE=$1
KEYWORD=${2:-"error"}   # If no keyword given, default to "error"

# --- Counter variable to track keyword hits ---
COUNT=0

# --- Retry counter for do-while style empty-file handling ---
RETRY=0
MAX_RETRIES=2

echo "============================================================"
echo "              LOG FILE ANALYZER                            "
echo "    Student: Deshna Jain | Reg: 24BCY10158                 "
echo "============================================================"

# --- Validate that a log file argument was provided ---
if [ -z "$LOGFILE" ]; then
    echo ""
    echo "  [ERROR] No log file specified."
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    echo ""
    # Suggest a common Git-related log path
    echo "  Tip: Git logs are usually in your repository at .git/logs/HEAD"
    echo "============================================================"
    exit 1
fi

# --- Check that the specified file actually exists ---
if [ ! -f "$LOGFILE" ]; then
    echo ""
    echo "  [ERROR] File not found: $LOGFILE"
    echo "  Please check the path and try again."
    echo "============================================================"
    exit 1
fi

echo ""
echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD' (case-insensitive)"
echo ""

# --- Do-while style retry loop if the file is empty ---
# We simulate a do-while using a while loop with a break condition.
# This retries reading the file up to MAX_RETRIES times if empty.
while true; do

    # Check if file is empty using -s (true if file has size > 0)
    if [ ! -s "$LOGFILE" ]; then
        RETRY=$((RETRY + 1))
        echo "  [WARNING] File appears to be empty. Retry $RETRY of $MAX_RETRIES..."
        sleep 1  # Brief pause before retry

        # If we've hit max retries, exit the retry loop
        if [ "$RETRY" -ge "$MAX_RETRIES" ]; then
            echo "  [INFO] File is empty after $MAX_RETRIES retries. No content to analyze."
            echo "============================================================"
            exit 0
        fi
    else
        # File has content — break out of the retry loop and proceed
        break
    fi

done

echo "  Scanning..."
echo "------------------------------------------------------------"

# --- While-read loop: process file line by line ---
# IFS= preserves leading/trailing whitespace in each line
# -r prevents backslash escaping
while IFS= read -r LINE; do

    # if-then: check if this line contains the keyword (case-insensitive)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))    # Increment counter for each matching line
    fi

done < "$LOGFILE"   # Redirect the file into the while loop as stdin

# --- Print summary result ---
echo ""
echo "  [RESULT] Keyword '$KEYWORD' found $COUNT time(s) in:"
echo "           $LOGFILE"
echo ""

# --- Print the last 5 matching lines for context ---
echo "------------------------------------------------------------"
echo "  Last 5 matching lines:"
echo "------------------------------------------------------------"

# Use grep (case-insensitive) piped to tail to get last 5 matches
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -n "$MATCHES" ]; then
    # Print each matching line with a prefix marker
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
else
    echo "  (No matching lines found)"
fi

echo "------------------------------------------------------------"
echo "  Total matches : $COUNT"
echo "  File analyzed : $LOGFILE"
echo "============================================================"
