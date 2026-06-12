#!/usr/bin/env bash
# Ultimate Scraper Toolkit — Mac/Linux 一键安装
# 用法: bash install.sh
# 作者: Claude Code + JIANGXIA
# 日期: 2026-06-10

set -e

# ═══════════════════════════════════════
# 1. 颜色
# ═══════════════════════════════════════
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
NC='\033[0m'

success() { echo -e "${GREEN}✅${NC} $1"; }
info()    { echo -e "${CYAN}📦${NC} $1"; }
warn()    { echo -e "${YELLOW}⚠️${NC}  $1"; }
error()   { echo -e "${RED}❌${NC} $1"; }
step()    { echo ""; echo -e "${MAGENTA}━━━ $1 ━━━${NC}"; }

echo ""
echo -e "${CYAN}╔══════════════════════════════════════════════╗"
echo -e "║   🕷️  Ultimate Scraper Toolkit Installer    ║"
echo -e "║   macOS / Linux Edition                     ║"
echo -e "╚══════════════════════════════════════════════╝${NC}"
echo ""

FAILS=()
CLAUDE_SETTINGS="$HOME/.claude/settings.json"

# ═══════════════════════════════════════
# 2. 环境检查
# ═══════════════════════════════════════
step "Step 1/6: 检查环境"

# Python
if command -v python3 &>/dev/null; then
    success "Python: $(python3 --version 2>&1)"
    PIP="pip3"
    PY="python3"
elif command -v python &>/dev/null; then
    success "Python: $(python --version 2>&1)"
    PIP="pip"
    PY="python"
else
    error "未找到 Python 3.10+。请安装: brew install python3 (Mac) 或 apt install python3 (Linux)"
    FAILS+=("Python")
fi

# Node.js
if command -v node &>/dev/null; then
    success "Node.js: $(node --version)"
else
    error "未找到 Node.js。请安装: brew install node (Mac) 或 apt install nodejs (Linux)"
    FAILS+=("Node.js")
fi

# jq (JSON 处理)
if command -v jq &>/dev/null; then
    HAS_JQ=true
else
    warn "jq 未安装，将用 Python 处理 JSON"
    HAS_JQ=false
fi

if [ ${#FAILS[@]} -gt 0 ]; then
    error "请修复以上环境问题后重试。"
    exit 1
fi

# 检测是否在中国大陆 → 使用清华镜像
MIRROR="https://pypi.tuna.tsinghua.edu.cn/simple"
MIRROR_FLAGS=(-i "$MIRROR" --trusted-host "pypi.tuna.tsinghua.edu.cn")

# ═══════════════════════════════════════
# 3. 安装 Python 库
# ═══════════════════════════════════════
step "Step 2/6: 安装 Python 爬虫库"
PY_LIBS=(
    "crawl4ai"
    "trafilatura"
    "newspaper4k"
    "markitdown"
    "httpx"
    "crw"
)

for lib in "${PY_LIBS[@]}"; do
    info "安装 $lib ..."
    if $PIP install "$lib" --upgrade "${MIRROR_FLAGS[@]}" 2>&1 | tail -1; then
        success "$lib"
    else
        warn "镜像失败，尝试默认源: $lib"
        if $PIP install "$lib" --upgrade 2>&1 | tail -1; then
            success "$lib (默认源)"
        else
            error "$lib 安装失败"
            FAILS+=("$lib")
        fi
    fi
done

# ═══════════════════════════════════════
# 4. 安装 MCP Server
# ═══════════════════════════════════════
step "Step 3/6: 安装 MCP Server"
NPM_PKGS=(
    "one-search-mcp"
    "crw-mcp"
)

for pkg in "${NPM_PKGS[@]}"; do
    info "安装 $pkg ..."
    if npm install -g "$pkg" 2>&1 | tail -1; then
        success "$pkg"
    else
        error "$pkg 安装失败"
        FAILS+=("$pkg")
    fi
done

# Mac/Linux 不需要 crw-mcp-win32-x64
OS_TYPE=$(uname -s)
ARCH=$(uname -m)
case "$OS_TYPE" in
    Darwin)
        if [ "$ARCH" = "arm64" ]; then CRW_PLATFORM="crw-mcp-darwin-arm64"
        else CRW_PLATFORM="crw-mcp-darwin-x64"; fi
        ;;
    Linux)
        if [ "$ARCH" = "aarch64" ]; then CRW_PLATFORM="crw-mcp-linux-arm64"
        else CRW_PLATFORM="crw-mcp-linux-x64"; fi
        ;;
esac

if [ -n "$CRW_PLATFORM" ]; then
    info "安装平台专用 crw-mcp: $CRW_PLATFORM"
    npm install -g "$CRW_PLATFORM" 2>&1 | tail -1 && success "$CRW_PLATFORM" || warn "$CRW_PLATFORM 跳过（不影响使用）"
fi

# ═══════════════════════════════════════
# 5. 下载 nltk 数据
# ═══════════════════════════════════════
step "Step 4/6: 下载 nltk 数据"
if $PY -c "
import nltk
nltk.download('punkt', quiet=True)
nltk.download('punkt_tab', quiet=True)
print('OK')
" 2>&1 | grep -q "OK"; then
    success "nltk punkt + punkt_tab"
else
    warn "nltk 下载失败（不影响核心功能）"
    echo "  手动: python -c \"import nltk; nltk.download('punkt'); nltk.download('punkt_tab')\""
fi

# ═══════════════════════════════════════
# 6. 注入 MCP 配置
# ═══════════════════════════════════════
step "Step 5/6: 配置 Claude Code MCP Server"

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ -f "$CLAUDE_SETTINGS" ]; then
    info "检测到已有 settings.json"

    # 备份
    BACKUP="$CLAUDE_SETTINGS.backup-$(date +%Y%m%d-%H%M%S)"
    cp "$CLAUDE_SETTINGS" "$BACKUP"
    success "已备份: $BACKUP"

    # 检查是否已配置
    if grep -q '"one-search"' "$CLAUDE_SETTINGS" 2>/dev/null && grep -q '"crw"' "$CLAUDE_SETTINGS" 2>/dev/null; then
        success "MCP Server 已配置，跳过"
    else
        # 用 Python 插入 mcpServers（跨平台兼容）
        $PY -c "
import json
with open('$CLAUDE_SETTINGS', 'r') as f:
    settings = json.load(f)

if 'mcpServers' not in settings:
    settings['mcpServers'] = {}

settings['mcpServers'].update({
    'one-search': {'command': 'npx', 'args': ['-y', 'one-search-mcp']},
    'crw': {'command': 'npx', 'args': ['-y', 'crw-mcp']}
})

with open('$CLAUDE_SETTINGS', 'w') as f:
    json.dump(settings, f, indent=2, ensure_ascii=False)
    f.write('\n')
print('OK')
" && success "MCP Server 已注入 settings.json" || warn "注入失败，请手动合并 mcp-servers.json"
    fi
else
    info "未找到 settings.json，创建新配置..."
    mkdir -p "$(dirname "$CLAUDE_SETTINGS")"
    $PY -c "
import json
settings = {
    'mcpServers': {
        'one-search': {'command': 'npx', 'args': ['-y', 'one-search-mcp']},
        'crw': {'command': 'npx', 'args': ['-y', 'crw-mcp']}
    }
}
with open('$CLAUDE_SETTINGS', 'w') as f:
    json.dump(settings, f, indent=2, ensure_ascii=False)
    f.write('\n')
"
    success "已创建 settings.json"
fi

# ═══════════════════════════════════════
# 7. 验证
# ═══════════════════════════════════════
step "Step 6/6: 验证安装"
$PY "$SCRIPT_DIR/verify.py" 2>&1

# ═══════════════════════════════════════
# 8. 最终报告
# ═══════════════════════════════════════
echo ""
echo -e "${CYAN}════════════════════════════════════════${NC}"
if [ ${#FAILS[@]} -eq 0 ]; then
    success "全组件安装成功！重启 Claude Code 即可使用。"
else
    warn "以下组件安装失败，可手动修复："
    for f in "${FAILS[@]}"; do error "$f"; done
fi
echo ""
info "快速测试: python verify.py"
info "MCP Server 将在重启 Claude Code 后自动加载"
info "详细文档: README.md"
echo ""
