#!/bin/bash

echo "===== AUTO VPN STARTER ====="

echo "1. Connect VPN"
echo "2. Disconnect VPN"
echo "3. Show My IP"
echo "4. Exit"

read -p "Enter your choice: " choice

case $choice in

1)
    sudo wg-quick up wg0
    echo "VPN connection requested."
    ;;

2)
    sudo wg-quick down wg0
    echo "VPN disconnected."
    ;;

3)
    echo "Your Public IP Address:"
    curl -s https://api.ipify.org
    echo
    ;;

4)
    echo "Exiting..."
    ;;

*)
    echo "Invalid choice."
    ;;

esac
