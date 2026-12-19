#!/bin/bash
# backup.sh - Creates timestamped backup, keeps only last 3
SRC="$HOME/linux-fundamentals-project-70181981/site"
DEST="$HOME/backups"
mkdir -p "$DEST" || { echo "Error: cannot create backup folder" >&2; exit 1; }
FILE="$DEST/backup-$(date +%Y%m%d-%H%M%S).tar.gz"
tar -czf "$FILE" -C "$HOME/linux-fundamentals-project-70181981" site || { echo "Error: backup failed" >&2; exit 1; }
ls -t "$DEST"/backup-*.tar.gz | tail -n +4 | xargs -r rm --
echo "Backup created: $FILE"
exit 0
