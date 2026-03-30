#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: Swasti Pandey | Reg No: 24BAI10637
# Course: Open Source Software
# Description: Loops through key system directories and reports
#              their permissions, ownership, and disk usage.
#              Also checks Python's config directory specifically.

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib")

echo "======================================================="
echo "         DISK AND PERMISSION AUDITOR                   "
echo "======================================================="
echo ""
echo "Auditing key system directories..."
echo ""
printf "%-20s %-25s %-10s\n" "Directory" "Permissions (type/user/group)" "Size"
echo "-------------------------------------------------------"

# --- for loop: iterate over each directory ---
for DIR in "${DIRS[@]}"; do

    # Check if directory exists before trying to read it
    if [ -d "$DIR" ]; then

        # Extract permissions, owner, and group using ls and awk
        # awk prints fields: $1=perms, $3=owner, $4=group
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')

        # Get human-readable size with du; suppress permission errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted row
        printf "%-20s %-25s %-10s\n" "$DIR" "$PERMS" "${SIZE:-N/A}"

    else
        # Directory does not exist on this system
        printf "%-20s %-35s\n" "$DIR" "[does not exist on this system]"
    fi

done

echo ""
echo "-------------------------------------------------------"
echo "  Python-Specific Directory Check:"
echo "-------------------------------------------------------"

# --- Check common Python installation and config directories ---
# Python can live in different locations depending on OS and version

PYTHON_DIRS=(
    "/usr/lib/python3"
    "/usr/lib/python3.11"
    "/usr/lib/python3.12"
    "/usr/local/lib/python3"
    "/etc/python3"
)

FOUND=0   # Flag to track if any Python dir was found

for PYDIR in "${PYTHON_DIRS[@]}"; do
    if [ -d "$PYDIR" ]; then
        FOUND=1
        PERMS=$(ls -ld "$PYDIR" | awk '{print $1, $3, $4}')
        SIZE=$(du -sh "$PYDIR" 2>/dev/null | cut -f1)
        echo ""
        echo "  Found Python directory : $PYDIR"
        echo "  Permissions            : $PERMS"
        echo "  Size on disk           : ${SIZE:-N/A}"
    fi
done

# --- If no Python directory was found, notify the user ---
if [ "$FOUND" -eq 0 ]; then
    echo ""
    echo "  No standard Python library directory found."
    echo "  Python may be installed via a non-standard path or virtual environment."
    echo "  Try: python3 -c \"import sys; print(sys.path)\" to find it."
fi

echo ""
echo "======================================================="
echo "  Tip: Permissions like 'rwxr-xr-x' mean the owner"
echo "  can read/write/execute; others can only read/execute."
echo "  This is fundamental to Linux security and OSS trust."
echo "======================================================="
