#!/bin/bash
# =============================================================
# Script 1: System Identity Report
# Author      : Deshna Jain
# Reg. Number : 24BCY10158
# Course      : Open Source Software
# Description : Displays a welcome-style identity card for the
#               Linux system, showing kernel, user, uptime,
#               distro info, and the OSS license of the OS.
# =============================================================

# --- Student and project variables ---
STUDENT_NAME="Deshna Jain"
REG_NUMBER="24BCY10158"
SOFTWARE_CHOICE="Git"

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                          # Kernel version
ARCH=$(uname -m)                            # CPU architecture
USER_NAME=$(whoami)                         # Currently logged-in user
HOME_DIR=$HOME                              # User's home directory
UPTIME=$(uptime -p)                         # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y')        # e.g. Monday, 01 January 2025
CURRENT_TIME=$(date '+%H:%M:%S %Z')         # e.g. 14:30:00 IST
HOSTNAME=$(hostname)                        # Machine hostname

# --- Detect Linux distribution name ---
# /etc/os-release is the standard file for distro identification
if [ -f /etc/os-release ]; then
    # Source the file to get PRETTY_NAME variable
    . /etc/os-release
    DISTRO="$PRETTY_NAME"
else
    # Fallback if os-release is not available
    DISTRO="Unknown Distribution"
fi

# --- Determine OS license message ---
# Most Linux distributions are based on the GPL v2 kernel.
# We use a case statement to tailor the message to the distro.
case "$ID" in
    ubuntu|debian|linuxmint)
        LICENSE_MSG="This OS is built on the Linux Kernel, licensed under GNU GPL v2."
        ;;
    fedora|rhel|centos|rocky|almalinux)
        LICENSE_MSG="This OS is built on the Linux Kernel, licensed under GNU GPL v2."
        ;;
    arch|manjaro|garuda)
        LICENSE_MSG="This OS is built on the Linux Kernel, licensed under GNU GPL v2."
        ;;
    *)
        # Generic fallback for any other Linux distro
        LICENSE_MSG="This OS is built on the Linux Kernel, licensed under GNU GPL v2."
        ;;
esac

# --- Display the report using formatted echo output ---
echo "============================================================"
echo "        OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT         "
echo "============================================================"
echo "  Student   : $STUDENT_NAME ($REG_NUMBER)"
echo "  Software  : $SOFTWARE_CHOICE"
echo "------------------------------------------------------------"
echo "  Hostname  : $HOSTNAME"
echo "  Distro    : $DISTRO"
echo "  Kernel    : $KERNEL"
echo "  Arch      : $ARCH"
echo "------------------------------------------------------------"
echo "  User      : $USER_NAME"
echo "  Home Dir  : $HOME_DIR"
echo "------------------------------------------------------------"
echo "  Date      : $CURRENT_DATE"
echo "  Time      : $CURRENT_TIME"
echo "  Uptime    : $UPTIME"
echo "------------------------------------------------------------"
echo "  License   : $LICENSE_MSG"
echo "============================================================"
echo ""
echo "  Git — The version control tool Linus Torvalds built"
echo "  because proprietary tools failed the open-source world."
echo "============================================================"
