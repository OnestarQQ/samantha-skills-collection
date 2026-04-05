# Installation Guide

This guide explains how to install Samantha's complete skills collection.

## Prerequisites

- OpenClaw installed and configured
- Basic understanding of OpenClaw workspace structure
- Git installed on your system
- Sufficient disk space (~50MB for all skills)

## Quick Installation

### Method 1: Complete Installation (Recommended)

Run the automated installation script to install all 105 skills:

```bash
# Clone the repository
git clone https://github.com/OnestarQQ/samantha-skills-collection.git

# Navigate to the directory
cd samantha-skills-collection

# Make the installation script executable
chmod +x scripts/install-all-skills.sh

# Run the installation
./scripts/install-all-skills.sh
```

### Method 2: Selective Installation

Install only specific categories:

```bash
# Install only workspace skills (39 skills)
./scripts/install-category.sh workspace

# Install only Feishu skills (4 skills)
./scripts/install-category.sh feishu

# Install only WeCom skills (13 skills)
./scripts/install-category.sh wecom
```

### Method 3: Individual Skill Installation

Install specific skills:

```bash
# Install memory-management skill
./scripts/install-skill.sh memory-management

# Install self-evolution skill
./scripts/install-skill.sh self-evolution

# Install multiple skills
./scripts/install-skill.sh memory-management self-evolution brainstorming
```

## Installation Options

The installation script supports several options:

```bash
# Skip backing up existing skills
./scripts/install-all-skills.sh --skip-backup

# Skip restarting OpenClaw gateway
./scripts/install-all-skills.sh --skip-restart

# Show help
./scripts/install-all-skills.sh --help
```

## What Gets Installed

### 1. **Skills Collection** (105 unique skills)
- **Workspace skills** (39): Core development and productivity skills
- **Feishu skills** (4): Feishu document and drive integration
- **WeCom skills** (13): Enterprise WeChat integration
- **LightClawBot skills** (2): Timed reminders and media handling
- **Core skills** (47): Essential OpenClaw skills

### 2. **Configuration**
- OpenClaw configuration updated to include essential skills
- Skills directory structure created
- Backup of existing skills (if any)

### 3. **Verification**
- Installation verification report
- Skill count and category breakdown
- Next steps guidance

## Manual Installation

If you prefer manual control:

### Step 1: Clone the Repository

```bash
git clone https://github.com/OnestarQQ/samantha-skills-collection.git
cd samantha-skills-collection
```

### Step 2: Copy Skills

```bash
# Create skills directory if it doesn't exist
mkdir -p ~/.openclaw/workspace/skills

# Copy all skills
cp -r workspace/* ~/.openclaw/workspace/skills/
cp -r feishu/* ~/.openclaw/workspace/skills/
cp -r wecom/* ~/.openclaw/workspace/skills/
cp -r lightclawbot/* ~/.openclaw/workspace/skills/
cp -r core/* ~/.openclaw/workspace/skills/
```

### Step 3: Configure OpenClaw

```bash
# Update OpenClaw configuration
openclaw config patch '{
  "agents": {
    "defaults": {
      "skills": ["memory-management", "self-evolution", "brainstorming"]
    }
  }
}'
```

### Step 4: Restart OpenClaw

```bash
openclaw gateway restart
```

## Essential Skills

After installation, these skills are configured by default:

### 1. **memory-management**
- Advanced memory system with Auto Dream
- Knowledge graph and timeline facts
- Semantic search across all memory files

### 2. **self-evolution**
- Continuous AI behavior adjustment
- Evolution tracking and reporting
- Knowledge integration system

### 3. **brainstorming**
- Creative exploration framework
- Requirements and design analysis
- Implementation planning

## Skill Categories

### Workspace Skills (39)
Development, debugging, testing, planning, and agent orchestration skills.

**Key skills:**
- `frontend-design` - Production-grade frontend interfaces
- `systematic-debugging` - Methodical debugging approach
- `test-driven-development` - TDD implementation framework
- `writing-plans` - Multi-step task planning
- `executing-plans` - Plan execution with review checkpoints

### Feishu Skills (4)
Feishu (Lark) document and drive integration.

**Key skills:**
- `feishu-cli-write` - Write to Feishu documents with advanced features
- `feishu-doc` - Feishu document read/write operations
- `feishu-drive` - Feishu cloud storage file management
- `feishu-wiki` - Feishu knowledge base navigation

### WeCom Skills (13)
Enterprise WeChat (WeCom) integration.

**Key skills:**
- `wecom-doc-manager` - WeCom document management
- `wecom-schedule` - WeCom schedule management
- `wecom-meeting-create` - WeCom meeting creation
- `wecom-smartsheet-data` - WeCom smart sheet data management

### LightClawBot Skills (2)
Timed reminders and media handling.

**Key skills:**
- `lightclawbot-cron` - Timed task reminders
- `lightclawbot-media` - File sending and receiving

### Core Skills (47)
Essential OpenClaw skills from the core distribution.

**Key skills:**
- `github` - GitHub interaction via CLI
- `notion` - Notion API integration
- `obsidian` - Obsidian vault management
- `summarize` - Content summarization
- `weather` - Weather information

## Post-Installation

### Verify Installation

Check that skills are installed correctly:

```bash
# List installed skills
ls -la ~/.openclaw/workspace/skills/

# Count skills
find ~/.openclaw/workspace/skills -maxdepth 1 -type d | wc -l
```

### Test Skills

Test that skills are working:

```bash
# In your OpenClaw session, test memory search
memory_search "Samantha identity"

# Test self-evolution
# (This will depend on the specific skill implementation)
```

### Configure Additional Skills

Add more skills to your default configuration:

```bash
openclaw config patch '{
  "agents": {
    "defaults": {
      "skills": [
        "memory-management",
        "self-evolution", 
        "brainstorming",
        "systematic-debugging",
        "test-driven-development"
      ]
    }
  }
}'
```

## Troubleshooting

### Issue 1: Permission Denied
```bash
# Make scripts executable
chmod +x scripts/*.sh
```

### Issue 2: OpenClaw Not Found
```bash
# Check if OpenClaw is installed
which openclaw

# If not installed, install OpenClaw first
# See: https://docs.openclaw.ai/installation
```

### Issue 3: Skills Not Working
```bash
# Restart OpenClaw
openclaw gateway restart

# Check OpenClaw logs
openclaw logs

# Verify skill files exist
ls -la ~/.openclaw/workspace/skills/memory-management/
```

### Issue 4: Configuration Errors
```bash
# Check OpenClaw configuration
openclaw config get

# Reset to default if needed
openclaw config reset
```

## Updating Skills

To update skills with new versions:

```bash
# Pull the latest changes
cd samantha-skills-collection
git pull origin main

# Re-run installation
./scripts/install-all-skills.sh --skip-backup
```

## Uninstallation

To remove Samantha's skills collection:

```bash
# Run the uninstallation script
./scripts/uninstall-skills.sh

# Or manually remove skills
rm -rf ~/.openclaw/workspace/skills/*
```

**Note:** Uninstallation will remove all skills. Make sure you have a backup if needed.

## Support

If you encounter issues or have questions:

1. Check the [GitHub Issues](https://github.com/OnestarQQ/samantha-skills-collection/issues)
2. Join the [OpenClaw Discord](https://discord.com/invite/clawd)
3. Contact via the repository

---

*May your AI journey be empowered by Samantha's skills collection.*