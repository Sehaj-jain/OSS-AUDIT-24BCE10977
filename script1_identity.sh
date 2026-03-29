#!/bin/bash
# Script 1: System Identity Report
# Author: sehaj_jain
# Course: Open Source Software [cite: 102, 103, 104]

# --- Variables [cite: 105]
STUDENT_NAME="sehaj_jain"
SOFTWARE_CHOICE="Apache HTTP Server"
KERNEL=$(uname -r)
USER_NAME=$(whoami)
UPTIME=$(uptime -p)
DISTRO=$(lsb_release -d | cut -f2)
CURRENT_DATE=$(date)

# --- Display [cite: 113]
echo "=========================================="
echo "          Open Source Audit               "
echo "=========================================="
echo "Student Name    : $STUDENT_NAME"
echo "Software Choice : $SOFTWARE_CHOICE"
echo "------------------------------------------"
echo "OS Distribution : $DISTRO"
echo "Kernel Version  : $KERNEL"
echo "Current User    : $USER_NAME"
echo "System Uptime   : $UPTIME"
echo "Current Date    : $CURRENT_DATE"
echo "------------------------------------------"
echo "Note: This OS is covered by the GNU General Public License (GPL)."
echo "=========================================="
