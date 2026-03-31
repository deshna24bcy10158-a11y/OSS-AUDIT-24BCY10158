#!/bin/bash
# =============================================================
# Script 3: Disk and Permission Auditor
# Author      : Deshna Jain
# Reg. Number : 24BCY10158
# Course      : Open Source Software
# Description : Loops through key system directories and reports
#               their permissions, ownership, and disk usage.
#               Also checks Git's config directory specifically.
# =============================================================

# --- List of important system directories to audit ---
# These are standard Linux Filesystem Hierarchy Standard (FHS) paths
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/share/git-core")

echo "============================================================"
echo "         DISK AND PERMISSION AUDITOR                       "
echo "    Student: Deshna Jain | Reg: 24BCY10158                 "
echo "    Auditing key system directories...                     "
echo "============================================================"
echo ""
printf "%-30s %-20s %-10s\n" "DIRECTORY" "PERMISSIONS/OWNER" "SIZE"
echo "------------------------------------------------------------"

# --- For loop: iterate over each directory in the DIRS array ---
for DIR in "${DIRS[@]}"; do

    # Check if the directory actually exists before processing
    if [ -d "$DIR" ]; then

        # Extract permissions, owner, and group using ls -ld
        # awk prints field 1 (permissions), 3 (owner), 4 (group)
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')

        # Get human-readable size using du; suppress permission errors
        # cut -f1 takes only the size column (before the tab)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted row
        printf "%-30s %-20s %-10s\n" "$DIR" "$PERMS" "${SIZE:-N/A}"

    else
        # Directory does not exist on this system — still report it
        printf "%-30s %-20s %-10s\n" "$DIR" "[NOT FOUND]" "-"
    fi

done

echo ""
echo "============================================================"
echo "         GIT CONFIGURATION DIRECTORY CHECK                 "
echo "============================================================"

# --- Check Git-specific directories and config files ---
# Git stores its system config in /etc/gitconfig and user config in ~/.gitconfig

GIT_SYSTEM_CONF="/etc/gitconfig"
GIT_USER_CONF="$HOME/.gitconfig"
GIT_CORE_DIR="/usr/share/git-core"
GIT_HOOKS_DIR="/usr/share/git-core/templates/hooks"

# Array of Git-specific paths to inspect
GIT_PATHS=("$GIT_SYSTEM_CONF" "$GIT_USER_CONF" "$GIT_CORE_DIR" "$GIT_HOOKS_DIR")

for GPATH in "${GIT_PATHS[@]}"; do

    if [ -e "$GPATH" ]; then
        # -e checks existence for both files and directories
        GPERMS=$(ls -ld "$GPATH" | awk '{print $1, $3, $4}')
        GSIZE=$(du -sh "$GPATH" 2>/dev/null | cut -f1)
        echo "  [FOUND]   $GPATH"
        echo "            Permissions : $GPERMS"
        echo "            Size        : ${GSIZE:-N/A}"
    else
        echo "  [ABSENT]  $GPATH — not present on this system"
    fi
    echo ""

done

# --- Additional check: is git binary accessible? ---
echo "------------------------------------------------------------"
if which git &>/dev/null; then
    GIT_BIN=$(which git)
    GIT_BIN_PERMS=$(ls -l "$GIT_BIN" | awk '{print $1, $3, $4}')
    echo "  [GIT BINARY] $GIT_BIN"
    echo "               Permissions : $GIT_BIN_PERMS"
    echo "               Version     : $(git --version)"
else
    echo "  [GIT BINARY] git not found in PATH"
fi
echo "============================================================"
