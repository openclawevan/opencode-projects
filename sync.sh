#!/usr/bin/env bash
# OpenCode projects backup script
# Consolidates projects from ~/.openclaw/workspace into this repo

set -euo pipefail

BACKUP_DIR="/home/evan/opencode-backup"
WORKSPACE="/home/evan/.openclaw/workspace"

echo "🔄 Consolidating OpenCode projects..."

# Sync specific project directories
# Add more projects here as they are created
for project in sd-weather; do
    if [ -d "$WORKSPACE/$project" ]; then
        mkdir -p "$BACKUP_DIR/$project"
        # Sync excluding git metadata from the project folders themselves
        rsync -a --delete --exclude='.git' "$WORKSPACE/$project/" "$BACKUP_DIR/$project/"
    fi
done

# Commit if there are changes
cd "$BACKUP_DIR"
git add .
if git diff --cached --quiet; then
    echo "📎 No new files to backup."
else
    git commit -m "Sync projects: $(date '+%Y-%m-%d %H:%M:%S')"
    git push origin main
    echo "✅ Pushed to GitHub"
fi
