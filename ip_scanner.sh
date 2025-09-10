#!/bin/bash

# Check if base IP is provided
if [ -z "$1" ]; then
    echo "Usage: $0 <base-ip>  (Example: $0 192.168.1)"
    exit 1
fi

BASE_IP=$1

echo "Scanning network: ${BASE_IP}.0/24"
echo "----------------------------------"

for i in {1..254}; do
    IP="${BASE_IP}.${i}"
    ping -c 1 -W 1 "$IP" > /dev/null 2>&1

    if [ $? -eq 0 ]; then
        echo "[+] Host is up: $IP"
    else
        echo "[-] No response: $IP"
    fi
done
