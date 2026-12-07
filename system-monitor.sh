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

echo ""
echo "Checking internet connectivity..."
ping -c 2 -W 2 8.8.8.8 > /dev/null 2>&1
intout=$?
if [ "$intout" -ne 0 ]; then
	echo "the internet connectivity is not good/disconnected...!"
else 
	echo "the internet connectivity is good."
fi

echo ""
echo "Checking DNS connection..."
getent hosts google.com > /dev/null 2>&1
dnsout=$?
if [ "$dnsout" -ne 0 ]; then
	echo "DNS have some issue..!"
else
	echo "DNS is working fine."

fi

