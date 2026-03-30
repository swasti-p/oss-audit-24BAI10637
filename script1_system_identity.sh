#!/bin/bash
# Script 1: System Identity Report
# Author: Swasti Pandey | Reg No: 24BAI10637
# Course: Open Source Software
# Description: Displays a welcome screen with system information
#              and open-source license details for the OS.

# --- Variables ---
STUDENT_NAME="Swasti Pandey"         # Student's name
REG_NO="24BAI10637"                  # Registration number
SOFTWARE_CHOICE="Python"             # Chosen OSS project

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                   # Get kernel version
USER_NAME=$(whoami)                  # Get current logged-in user
HOME_DIR=$HOME                       # Get home directory of current user
UPTIME=$(uptime -p)                  # Get human-readable system uptime
CURRENT_DATE=$(date '+%d %B %Y, %H:%M:%S')   # Get formatted current date and time

# --- Get Linux distribution name from /etc/os-release ---
if [ -f /etc/os-release ]; then
    DISTRO=$(grep '^PRETTY_NAME' /etc/os-release | cut -d= -f2 | tr -d '"')
else
    DISTRO="Unknown Linux Distribution"   # Fallback if file not found
fi

# --- OS License message ---
# The Linux kernel (and most GNU/Linux distributions) are licensed under GPL v2
OS_LICENSE="GNU General Public License v2 (GPL v2)"

# --- Display formatted welcome screen ---
echo "======================================================="
echo "       OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT      "
echo "======================================================="
echo ""
echo "  Student     : $STUDENT_NAME ($REG_NO)"
echo "  Software    : $SOFTWARE_CHOICE"
echo ""
echo "-------------------------------------------------------"
echo "  Linux Distribution : $DISTRO"
echo "  Kernel Version     : $KERNEL"
echo "  Logged-in User     : $USER_NAME"
echo "  Home Directory     : $HOME_DIR"
echo "  System Uptime      : $UPTIME"
echo "  Date & Time        : $CURRENT_DATE"
echo "-------------------------------------------------------"
echo ""
echo "  OS License: $OS_LICENSE"
echo "  The Linux kernel is free software — you are free to"
echo "  run, study, share, and modify it under the GPL v2."
echo ""
echo "======================================================="
