#!/bin/bash
# Claude Code Configuration Restore Script

BACKUP_DIR="$HOME/.claude/backups"

# List available backups
echo "Available backups:"
ls -1t "$BACKUP_DIR"/claude_config_*.tar.gz 2>/dev/null | head -5

if [ -z "$1" ]; then
  echo ""
  echo "Usage: /restore <backup-file>"
  echo "Example: /restore claude_config_20260330_120000.tar.gz"
  exit 1
fi

BACKUP_FILE="$BACKUP_DIR/$1"

if [ ! -f "$BACKUP_FILE" ]; then
  echo "Backup file not found: $BACKUP_FILE"
  exit 1
fi

# Create current config backup before restore
./backup-CLAUDE.md 2>/dev/null

# Extract backup
tar -xzf "$BACKUP_FILE" -C ~/

if [ $? -eq 0 ]; then
  echo "Configuration restored from: $1"
  echo "Please restart Claude Code to apply changes."
else
  echo "Restore failed."
  exit 1
fi
