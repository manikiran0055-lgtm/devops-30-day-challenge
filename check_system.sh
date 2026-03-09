#!/bin/bash

echo "--- SYSTEM HEALTH CHECK ---"

# 1. Check Uptime and Load
echo "Checking Uptime:"
uptime

# 2. Check Memory Usage
echo -e "\nChecking Memory (in MB):"
free -m

# 3. Check Disk Space
echo -e "\nChecking Disk Space:"
df -h | grep '^/dev/'

# 4. Check if a specific service is running (e.g., ssh)
echo -e "\nChecking SSH Service Status:"
systemctl is-active ssh

echo -e "\n--- CHECK COMPLETE ---"
