#!/bin/bash
TARGET_DIR="$HOME/Desktop/Git_hub"
cd "$TARGET_DIR" || exit

while true; do
    if ping -q -c 1 -W 1 8.8.8.8 >/dev/null 2>&1; then
        # Find new or modified items (completely bypasses local deletions)
        git status --porcelain | grep -E '^(\?\?| M)' | sed 's/^...//' | while IFS= read -r file; do
            if [ -f "$file" ] || [ -d "$file" ]; then
                git add "$file"
            fi
        done

        if ! git diff --cached --quiet; then
            git commit -m "Auto-backup: $(date +'%Y-%m-%d %H:%M:%S')"
            git push origin main
        fi
    fi
    sleep 60
done
