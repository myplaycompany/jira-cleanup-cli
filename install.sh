#!/bin/bash

# Jira Cleanup CLI Installer
# https://github.com/myplaycompany/jira-cleanup-cli

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}========================================${NC}"
echo -e "${BLUE}   Jira Cleanup CLI Installer${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Check dependencies
echo -e "${YELLOW}Checking dependencies...${NC}"

if ! command -v jira &> /dev/null; then
    echo -e "${RED}Error: jira-cli is not installed${NC}"
    echo "Install with: brew install jira-cli"
    exit 1
fi
echo -e "  ${GREEN}✓${NC} jira-cli"

if ! command -v gh &> /dev/null; then
    echo -e "${RED}Error: GitHub CLI is not installed${NC}"
    echo "Install with: brew install gh"
    exit 1
fi
echo -e "  ${GREEN}✓${NC} GitHub CLI"

if ! command -v python3 &> /dev/null; then
    echo -e "${RED}Error: Python 3 is not installed${NC}"
    exit 1
fi
echo -e "  ${GREEN}✓${NC} Python 3"

echo ""

# Determine script source (local or remote)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -f "$SCRIPT_DIR/bin/jira-cleanup-auto" ]; then
    # Local installation
    SOURCE_DIR="$SCRIPT_DIR"
else
    # Remote installation - download files
    echo -e "${YELLOW}Downloading scripts...${NC}"
    TEMP_DIR=$(mktemp -d)
    trap "rm -rf $TEMP_DIR" EXIT

    REPO_URL="https://raw.githubusercontent.com/myplaycompany/jira-cleanup-cli/main"

    curl -fsSL "$REPO_URL/bin/jira-cleanup" -o "$TEMP_DIR/jira-cleanup"
    curl -fsSL "$REPO_URL/bin/jira-cleanup-auto" -o "$TEMP_DIR/jira-cleanup-auto"
    curl -fsSL "$REPO_URL/commands/jira-cleanup.md" -o "$TEMP_DIR/jira-cleanup.md"
    curl -fsSL "$REPO_URL/config.sh" -o "$TEMP_DIR/config.sh"

    SOURCE_DIR="$TEMP_DIR"
fi

# Create directories
echo -e "${YELLOW}Installing scripts...${NC}"
mkdir -p ~/bin
mkdir -p ~/.claude/commands

# Copy scripts
if [ -f "$SOURCE_DIR/bin/jira-cleanup" ]; then
    cp "$SOURCE_DIR/bin/jira-cleanup" ~/bin/jira-cleanup
    cp "$SOURCE_DIR/bin/jira-cleanup-auto" ~/bin/jira-cleanup-auto
else
    cp "$SOURCE_DIR/jira-cleanup" ~/bin/jira-cleanup
    cp "$SOURCE_DIR/jira-cleanup-auto" ~/bin/jira-cleanup-auto
fi

chmod +x ~/bin/jira-cleanup
chmod +x ~/bin/jira-cleanup-auto
echo -e "  ${GREEN}✓${NC} ~/bin/jira-cleanup"
echo -e "  ${GREEN}✓${NC} ~/bin/jira-cleanup-auto"

# Copy Claude command
if [ -f "$SOURCE_DIR/commands/jira-cleanup.md" ]; then
    cp "$SOURCE_DIR/commands/jira-cleanup.md" ~/.claude/commands/jira-cleanup.md
else
    cp "$SOURCE_DIR/jira-cleanup.md" ~/.claude/commands/jira-cleanup.md
fi
echo -e "  ${GREEN}✓${NC} ~/.claude/commands/jira-cleanup.md"

# Add to PATH if needed
if ! echo "$PATH" | grep -q "$HOME/bin"; then
    echo ""
    echo -e "${YELLOW}Adding ~/bin to PATH...${NC}"

    SHELL_RC=""
    if [ -f ~/.zshrc ]; then
        SHELL_RC=~/.zshrc
    elif [ -f ~/.bashrc ]; then
        SHELL_RC=~/.bashrc
    elif [ -f ~/.bash_profile ]; then
        SHELL_RC=~/.bash_profile
    fi

    if [ -n "$SHELL_RC" ]; then
        if ! grep -q 'export PATH="$HOME/bin:$PATH"' "$SHELL_RC"; then
            echo 'export PATH="$HOME/bin:$PATH"' >> "$SHELL_RC"
            echo -e "  ${GREEN}✓${NC} Added to $SHELL_RC"
        fi
    fi
fi

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}   Installation Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "Usage:"
echo -e "  ${BLUE}jira-cleanup-auto --dry-run${NC}  # Preview changes"
echo -e "  ${BLUE}jira-cleanup-auto${NC}            # Auto run"
echo -e "  ${BLUE}jira-cleanup${NC}                 # Interactive mode"
echo -e "  ${BLUE}/jira-cleanup${NC}                # In Claude Code"
echo ""
echo -e "${YELLOW}Note: Restart your terminal or run 'source ~/.zshrc'${NC}"
