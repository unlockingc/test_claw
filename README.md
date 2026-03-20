# OpenClaw Configuration Backup
# Created: $(date)

## User Info
- Git: dorado <houyxthu2012@gmail.com>

## Installed Plugins/Extensions
$(ls -1 /root/.openclaw/extensions/)

## Installed Skills
$(ls -1 /root/.openclaw/skills/)

## Key Files
- openclaw.json - Main configuration (see openclaw.json.example for structure)
- workspace/ - Working directory with memory files
  - AGENTS.md
  - SOUL.md
  - TOOLS.md
  - MEMORY.md
  - SESSION-STATE.md
  - .learnings/ - Error and learning logs
  - memory/ - Daily memory files

## Setup Instructions
1. Install OpenClaw
2. Copy openclaw.json.example to ~/.openclaw/openclaw.json
3. Replace placeholder tokens with actual values
4. Install plugins: openclaw plugins install <plugin-name>
5. Clone skills to ~/.openclaw/skills/

## Tokens Required
- KIMI_API_KEY - For Kimi AI
- YUQUE_TOKEN - For Yuque integration
- SUPERMEMORY_API_KEY (optional) - For cloud backup
- MEM0_API_KEY (optional) - For auto-extraction
