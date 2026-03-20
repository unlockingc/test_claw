#!/bin/bash
# OpenClaw Backup Script
# Usage: ./backup-openclaw.sh

BACKUP_DIR="openclaw-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BACKUP_DIR"

echo "Backing up OpenClaw configuration..."

# 配置文件（脱敏）
cp openclaw.json "$BACKUP_DIR/openclaw.json.backup"

# 工作区文件（不包含 .git）
mkdir -p "$BACKUP_DIR/workspace"
cp -r workspace/AGENTS.md workspace/SOUL.md workspace/TOOLS.md workspace/IDENTITY.md workspace/USER.md workspace/MEMORY.md workspace/SESSION-STATE.md workspace/BOOTSTRAP.md "$BACKUP_DIR/workspace/" 2>/dev/null || true
cp -r workspace/memory "$BACKUP_DIR/workspace/" 2>/dev/null || true
cp -r workspace/.learnings "$BACKUP_DIR/workspace/" 2>/dev/null || true

# 插件清单
mkdir -p "$BACKUP_DIR/extensions"
ls -la extensions/ > "$BACKUP_DIR/extensions/list.txt"

# 技能清单
mkdir -p "$BACKUP_DIR/skills"
ls -la skills/ > "$BACKUP_DIR/skills/list.txt"

# 其他配置
mkdir -p "$BACKUP_DIR/agents"
cp -r agents/* "$BACKUP_DIR/agents/" 2>/dev/null || true

echo "Backup created: $BACKUP_DIR"
echo "Remember to remove sensitive tokens before committing!"
