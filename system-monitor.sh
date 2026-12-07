#!/bin/bash

echo "Checking a system."
echo ""

echo "Checking CPU.."
echo "UPTIME:"
uptime
echo "Total cores:"
nproc


echo""
echo "Checking a memory..."
echo "Total free memory:"
free -h

echo ""
echo "Disk report..."
echo "Total free disk:"
df -h

echo ""
echo "Checking uptime..."
echo "Total uptime:"
uptime


echo ""
echo "Checking SSH..."
dpkg -s openssh-server > /dev/null 2>&1
sshout=$?
systemctl is-enabled ssh > /dev/null 2>&1
sshenableout=$?
systemctl is-active ssh > /dev/null 2>&1
sshactiveout=$?
if [ $sshout -ne 0 ]; then
	echo "ssh isn't installed.!"
else echo "ssh is installed.."
fi
if [ $sshenableout -ne 0 ]; then
	echo "ssh is not enabled.."
else
	echo "ssh is enabled..!"
fi
if [ $sshactiveout -ne 0 ]; then
	echo "ssh is not active.. "
else
	echo "ssh is active..!"
fi

