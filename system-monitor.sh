#!/bin/bash

echo "Checking a system."
echo ""

echo "Checking CPU.."
echo "UPTIME:"
uptime
echo "Total cores:"
nproc
sleep 2


echo""
echo "Checking a memory..."
echo "Total free memory:"
free -h
sleep 2

echo ""
echo "Disk report..."
echo "Total free disk:"
df -h
sleep 2

echo ""
echo "Checking uptime..."
echo "Total uptime:"
uptime
