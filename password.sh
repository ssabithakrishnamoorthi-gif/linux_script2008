#!/bin/bash

echo "===== PASSWORD GENERATOR ====="

read -p "Enter password length: " length

if ! [[ "$length" =~ ^[0-9]+$ ]] || [ "$length" -lt 8 ] || [ "$length" -gt 128 ]; then
    echo "Enter a number between 8 and 128."
    exit 1
fi

password=$(LC_ALL=C tr -dc 'A-Za-z0-9!@#$%^&*()_+-=' < /dev/urandom | head -c "$length")

echo "Generated Password: $password"
