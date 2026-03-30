#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: Swasti Pandey | Reg No: 24BAI10637
# Course: Open Source Software
# Description: Interactively asks the user three questions and
#              generates a personalised open source philosophy
#              statement, saving it to a .txt file.

# --- Alias concept demonstrated via comment ---
# In a live shell session you might run: alias gs='git status'
# Aliases are shortcut commands defined for convenience.
# Example: alias python='python3'
# This script demonstrates the same spirit — reusable, readable automation.

echo "======================================================="
echo "       OPEN SOURCE MANIFESTO GENERATOR                 "
echo "======================================================="
echo ""
echo "Answer three questions and I will write your personal"
echo "open source manifesto."
echo ""

# --- Read user input interactively with prompts ---
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you?  " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

echo ""

# --- Validate that all three answers were provided ---
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "ERROR: All three questions must be answered."
    echo "Please run the script again and provide all answers."
    exit 1
fi

# --- Get current date for the manifesto timestamp ---
DATE=$(date '+%d %B %Y')

# --- Get current username for the output filename ---
OUTPUT="manifesto_$(whoami).txt"

# --- String concatenation: build the manifesto paragraph ---
# Using >> to append lines to the output file
# Using > first to create/overwrite the file cleanly

echo "Writing your manifesto to: $OUTPUT"
echo ""

# Create/overwrite the file with the first line
echo "==========================================" > "$OUTPUT"
echo "   MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "   Generated on: $DATE" >> "$OUTPUT"
echo "==========================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Compose the manifesto paragraph using the user's three answers
echo "I believe in the power of open source — not as a" >> "$OUTPUT"
echo "business strategy, but as a philosophy of life." >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Incorporate the user's answers into the paragraph
echo "Every day, I rely on $TOOL — a tool that someone" >> "$OUTPUT"
echo "built, shared, and gave to the world without asking" >> "$OUTPUT"
echo "for anything in return. That act of generosity is not" >> "$OUTPUT"
echo "naive. It is the foundation of modern computing." >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Use the 'freedom' answer meaningfully
echo "To me, freedom means $FREEDOM. In open source, that" >> "$OUTPUT"
echo "freedom is written into the license itself — the right" >> "$OUTPUT"
echo "to read the code, change it, and share it further." >> "$OUTPUT"
echo "No permission required. No lock-in. No secrets." >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Use the 'build' answer to express a personal commitment
echo "One day, I will build $BUILD — and I will share it" >> "$OUTPUT"
echo "freely, because I know that the best ideas grow when" >> "$OUTPUT"
echo "they are open. Standing on the shoulders of giants" >> "$OUTPUT"
echo "means building something others can stand on too." >> "$OUTPUT"
echo "" >> "$OUTPUT"

echo "This is my commitment to open source." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "— $(whoami), $DATE" >> "$OUTPUT"
echo "==========================================" >> "$OUTPUT"

# --- Display the manifesto on screen ---
echo "-------------------------------------------------------"
cat "$OUTPUT"
echo "-------------------------------------------------------"
echo ""
echo "Manifesto saved to: $OUTPUT"
echo "======================================================="
