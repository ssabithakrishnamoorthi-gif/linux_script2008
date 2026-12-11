#!/bin/bash

echo "===== DISK CLEANER ====="

echo "Searching files larger than 100 MB..."

mapfile -d '' files < <(find "$HOME" -type f -size +100M -print0)

if [ ${#files[@]} -eq 0 ]; then
    echo "No large files found."
    exit 0
fi

echo "Large files found:"

for file in "${files[@]}"; do
    printf '%s\n' "$file"
done

read -p "Do you want to delete these files? (yes/no): " answer

if [[ "$answer" == "yes" ]]; then
    for file in "${files[@]}"; do
        if rm -i -- "$file"; then
            echo "Deleted: $file"
        fi
    done
else
    echo "Deletion cancelled."
fi
