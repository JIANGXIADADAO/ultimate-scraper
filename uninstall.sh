#!/usr/bin/env bash
# Ultimate Scraper Toolkit — Mac/Linux 卸载
# 用法: bash uninstall.sh

set -e
GREEN='\033[0;32m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; MAGENTA='\033[0;35m'; NC='\033[0m'
success() { echo -e "${GREEN}✅${NC} $1"; }

echo -e "${CYAN}╔══════════════════════════════════════════════╗"
echo -e "║   🧹 Ultimate Scraper Toolkit Uninstaller    ║"
echo -e "╚══════════════════════════════════════════════╝${NC}"
echo ""

echo -e "${MAGENTA}Step 1/4: Remove Python libraries${NC}"
for lib in crawl4ai trafilatura newspaper4k crw; do
    echo "  Removing $lib..."
    pip3 uninstall -y "$lib" 2>/dev/null || true
done
success "Python libs removed (markitdown, httpx kept)"

echo ""
echo -e "${MAGENTA}Step 2/4: Remove MCP servers${NC}"
for pkg in one-search-mcp crw-mcp; do
    echo "  Removing $pkg..."
    npm uninstall -g "$pkg" 2>/dev/null || true
done
success "MCP servers removed"

echo ""
echo -e "${MAGENTA}Step 3/4: Clean nltk data${NC}"
rm -rf ~/nltk_data ~/AppData/Roaming/nltk_data 2>/dev/null || true
success "nltk data removed"

echo ""
echo -e "${MAGENTA}Step 4/4: Clean Claude Code MCP config${NC}"
echo -e "  ${YELLOW}MCP config kept in ~/.claude/settings.json${NC}"
echo -e "  ${YELLOW}To fully remove, delete 'mcpServers' block from settings.json${NC}"

echo ""
echo -e "${GREEN}Done.${NC}"
