#!/bin/bash

# Jira Cleanup CLI Uninstaller

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}Uninstalling Jira Cleanup CLI...${NC}"
echo ""

# Remove scripts
if [ -f ~/bin/jira-cleanup ]; then
    rm -f ~/bin/jira-cleanup
    echo -e "  ${GREEN}✓${NC} Removed ~/bin/jira-cleanup"
fi

if [ -f ~/bin/jira-cleanup-auto ]; then
    rm -f ~/bin/jira-cleanup-auto
    echo -e "  ${GREEN}✓${NC} Removed ~/bin/jira-cleanup-auto"
fi

# Remove Claude command
if [ -f ~/.claude/commands/jira-cleanup.md ]; then
    rm -f ~/.claude/commands/jira-cleanup.md
    echo -e "  ${GREEN}✓${NC} Removed ~/.claude/commands/jira-cleanup.md"
fi

echo ""
echo -e "${GREEN}Uninstall complete!${NC}"
