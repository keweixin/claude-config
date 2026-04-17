#!/bin/bash
# Claude Code Configuration Backup Script

BACKUP_DIR="$HOME/.claude/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_NAME="claude_config_${TIMESTAMP}.tar.gz"

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Create backup
tar -czf "$BACKUP_DIR/$BACKUP_NAME" \
  ~/.claude/settings.json \
  ~/.claude/profiles/ \
  ~/.claude/rules/ \
  ~/.claude/commands/ 2>/dev/null

if [ $? -eq 0 ]; then
  echo "Backup created: $BACKUP_DIR/$BACKUP_NAME"
  echo "Size: $(du -h $BACKUP_DIR/$BACKUP_NAME | cut -f1)"

  # Keep only last 10 backups
  cd "$BACKUP_DIR" && ls -t claude_config_*.tar.gz | tail -n +11 | xargs -r rm

  echo "Backup completed successfully."
else
  echo "Backup failed."
  exit 1
fi
