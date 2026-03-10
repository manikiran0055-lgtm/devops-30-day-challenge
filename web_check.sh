#!/bin/bash.

# Ask the user for a website URL
read -p "Enter a website to check (e.g., google.com): " site

# Use curl to check the status code (-I gets headers, -s is silent, -o sends output to nowhere)
status=$(curl -s -o /dev/null -w "%{http_code}" $site)

if [ $status -eq 200 ]; then
  echo "SUCCESS: $site is UP and running (Status: $status)"
else
  echo "WARNING: $site might be DOWN or redirected (Status: $status)"
fi
