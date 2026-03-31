#!/bin/bash
# =============================================================
# Script 2: FOSS Package Inspector
# Author      : Deshna Jain
# Reg. Number : 24BCY10158
# Course      : Open Source Software
# Description : Checks if a FOSS package is installed, displays
#               its version and license info, and prints a
#               philosophy note using a case statement.
# =============================================================

# --- Package to inspect (our chosen software is git) ---
PACKAGE="git"

echo "============================================================"
echo "           FOSS PACKAGE INSPECTOR                          "
echo "    Student: Deshna Jain | Reg: 24BCY10158                 "
echo "============================================================"
echo ""

# --- Detect package manager and check if package is installed ---
# Different Linux systems use different package managers.
# We check for rpm (Red Hat/Fedora) first, then dpkg (Debian/Ubuntu).

if command -v rpm &>/dev/null; then
    # ---- RPM-based system (Fedora, RHEL, CentOS, etc.) ----
    if rpm -q "$PACKAGE" &>/dev/null; then
        echo "[✔] $PACKAGE is INSTALLED on this system."
        echo ""
        echo "--- Package Details (from rpm) ---"
        # Use grep with Extended regex to pull specific fields
        rpm -qi "$PACKAGE" | grep -E 'Name|Version|License|Summary|URL'
    else
        echo "[✘] $PACKAGE is NOT installed on this system."
        echo "    To install: sudo dnf install $PACKAGE"
    fi

elif command -v dpkg &>/dev/null; then
    # ---- Debian/Ubuntu-based system ----
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
        echo "[✔] $PACKAGE is INSTALLED on this system."
        echo ""
        echo "--- Package Details (from dpkg) ---"
        # dpkg -s gives full status; pipe through grep for key fields
        dpkg -s "$PACKAGE" | grep -E 'Package|Version|License|Description|Homepage'
        echo ""
        # Also try apt-cache for a richer summary
        if command -v apt-cache &>/dev/null; then
            echo "--- Additional Info (apt-cache) ---"
            apt-cache show "$PACKAGE" 2>/dev/null | grep -E 'Version|Homepage|Description' | head -5
        fi
    else
        echo "[✘] $PACKAGE is NOT installed on this system."
        echo "    To install: sudo apt install $PACKAGE"
    fi

else
    # ---- Fallback: try 'which' to check if binary exists in PATH ----
    if which "$PACKAGE" &>/dev/null; then
        echo "[✔] $PACKAGE binary found at: $(which $PACKAGE)"
        echo "    Version: $($PACKAGE --version 2>/dev/null | head -1)"
    else
        echo "[✘] Could not detect package manager (rpm/dpkg not found)."
        echo "    $PACKAGE does not appear to be installed."
    fi
fi

echo ""
echo "============================================================"
echo "         OPEN SOURCE PHILOSOPHY — PACKAGE NOTES            "
echo "============================================================"

# --- Case statement: print a philosophy note based on the package ---
# Each branch gives a brief note about the open-source significance
# of the respective tool.
case "$PACKAGE" in
    git)
        echo "  Git: Born in 2005 when Linus Torvalds rejected proprietary"
        echo "  version control. Built in two weeks, now powers virtually"
        echo "  every software project on earth. GPL v2 — free forever."
        ;;
    httpd|apache2)
        echo "  Apache: The web server that helped build the open internet."
        echo "  Runs ~30% of all websites. Apache License 2.0 — permissive"
        echo "  and business-friendly without sacrificing open ideals."
        ;;
    mysql|mariadb)
        echo "  MySQL: Open source at the heart of millions of apps. Its"
        echo "  dual GPL/commercial model sparked debate about what 'open'"
        echo "  truly means when corporate interests enter the picture."
        ;;
    firefox)
        echo "  Firefox: A nonprofit browser fighting for an open, private,"
        echo "  and interoperable web. MPL 2.0 ensures the code stays free"
        echo "  even when embedded in larger works."
        ;;
    vlc)
        echo "  VLC: Started by students in Paris who just wanted to stream"
        echo "  video over a university network. Now plays virtually any"
        echo "  format on any OS. LGPL — freedom without restriction."
        ;;
    python3|python)
        echo "  Python: Shaped entirely by community consensus since 1991."
        echo "  The PSF license is permissive and welcoming. Python proves"
        echo "  that openness and quality are not mutually exclusive."
        ;;
    libreoffice)
        echo "  LibreOffice: Born from a community fork of OpenOffice when"
        echo "  Oracle acquired Sun. A lesson in how the open-source model"
        echo "  protects software from corporate capture."
        ;;
    *)
        # Fallback for any other package not listed above
        echo "  $PACKAGE: An open-source tool that embodies the principle"
        echo "  that software should be free to use, study, modify, and share."
        ;;
esac

echo "============================================================"
