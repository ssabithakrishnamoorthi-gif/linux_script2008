#!/bin/bash

echo "===== WEBSITE CHECKER ====="

read -p "Enter website name: " website

if [[ "$website" != http://* && "$website" != https://* ]]; then
    website="https://$website"
fi

result=$(curl -L -sS -o /dev/null \
-w "%{http_code} %{time_total}" \
--max-time 15 "$website")

if [ $? -eq 0 ]; then
    status=$(echo "$result" | awk '{print $1}')
    time=$(echo "$result" | awk '{print $2}')

    echo "Website Status: ONLINE"
    echo "HTTP Response Code: $status"
    echo "Response Time: $time seconds"
else
    echo "Website Status: OFFLINE or unreachable"
fi
