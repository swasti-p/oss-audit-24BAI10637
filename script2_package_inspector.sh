#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: Swasti Pandey | Reg No: 24BAI10637
# Course: Open Source Software
# Description: Checks if a given FOSS package is installed,
#              displays its version/license, and prints a
#              philosophy note about it using a case statement.

# --- Set the package to inspect ---
PACKAGE="python3"   # Our chosen OSS project is Python

# --- Check if the package is installed ---
# We try both rpm (RHEL/Fedora) and dpkg (Debian/Ubuntu) for compatibility

echo "======================================================="
echo "         FOSS PACKAGE INSPECTOR                        "
echo "======================================================="
echo ""
echo "Checking package: $PACKAGE"
echo "-------------------------------------------------------"

# --- Installation check using if-then-else ---
if command -v "$PACKAGE" &>/dev/null; then
    echo "STATUS   : $PACKAGE is INSTALLED on this system."
    echo ""

    # --- Try to get version info ---
    VERSION=$("$PACKAGE" --version 2>&1)
    echo "VERSION  : $VERSION"

    # --- Try rpm first, then dpkg, for package metadata ---
    if rpm -q python3 &>/dev/null; then
        echo ""
        echo "--- RPM Package Info ---"
        rpm -qi python3 | grep -E 'Version|License|Summary|Vendor'

    elif dpkg -l python3 &>/dev/null 2>&1; then
        echo ""
        echo "--- DPKG Package Info ---"
        dpkg -l python3 | grep -E '^ii' | awk '{print "Package: "$2"\nVersion: "$3}'

    else
        echo "(Package manager info not available — using command version above)"
    fi

else
    echo "STATUS   : $PACKAGE is NOT installed on this system."
    echo "TIP      : Install it using:"
    echo "           Ubuntu/Debian -> sudo apt install python3"
    echo "           RHEL/Fedora   -> sudo dnf install python3"
fi

echo ""
echo "-------------------------------------------------------"
echo "  Open Source Philosophy Note:"
echo "-------------------------------------------------------"

# --- case statement: prints a philosophy note based on package name ---
case $PACKAGE in
    python3|python)
        echo "  Python: Born from community, grown by community."
        echo "  Guido van Rossum created Python as a hobby project"
        echo "  that became the world's most popular language — shaped"
        echo "  entirely by open collaboration under the PSF License."
        ;;
    httpd|apache2)
        echo "  Apache: The web server that built the open internet."
        echo "  A group of webmasters patched an orphaned NCSA server"
        echo "  and formed the Apache Group — open source at its finest."
        ;;
    mysql|mariadb)
        echo "  MySQL/MariaDB: Open source at the heart of millions of apps."
        echo "  MySQL pioneered the dual-license model; MariaDB was forked"
        echo "  to keep the community version truly free forever."
        ;;
    git)
        echo "  Git: Linus built this when proprietary tools failed him."
        echo "  In two weeks he wrote the tool that now underpins"
        echo "  virtually all software development on the planet."
        ;;
    vlc)
        echo "  VLC: Built by students in Paris who just wanted to watch TV."
        echo "  A university streaming project became the world's most"
        echo "  versatile media player — a triumph of student open source."
        ;;
    firefox)
        echo "  Firefox: A nonprofit fighting for an open web."
        echo "  Mozilla exists specifically to ensure no single company"
        echo "  controls the browser that connects you to the world."
        ;;
    *)
        echo "  This is an open-source tool — free to use, study,"
        echo "  share, and improve. That freedom is its greatest feature."
        ;;
esac

echo ""
echo "======================================================="
