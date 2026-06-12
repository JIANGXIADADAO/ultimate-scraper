# Ultimate Scraper Toolkit — Windows 一键安装
# 用法: powershell -ExecutionPolicy Bypass -File install.ps1

Write-Host @"

╔══════════════════════════════════════════════╗
║   🕷️  Ultimate Scraper Toolkit Installer    ║
╚══════════════════════════════════════════════╝

"@ -ForegroundColor Cyan

$MIRROR = "https://pypi.tuna.tsinghua.edu.cn/simple"
$MIRROR_FLAGS = @("-i", $MIRROR, "--trusted-host", "pypi.tuna.tsinghua.edu.cn")
$SETTINGS = "$env:USERPROFILE\.claude\settings.json"
$SCRIPT_DIR = Split-Path -Parent $MyInvocation.MyCommand.Path

Write-Host "Step 1/6: Check environment" -ForegroundColor Magenta
python --version 2>&1 | ForEach-Object { Write-Host "  $_" }
node --version 2>&1 | ForEach-Object { Write-Host "  $_" }

Write-Host "`nStep 2/6: Install Python libraries" -ForegroundColor Magenta
$libs = @("crawl4ai", "trafilatura", "newspaper4k", "markitdown", "httpx", "crw")
foreach ($lib in $libs) {
    Write-Host "  Installing $lib ..." -NoNewline
    pip install $lib --upgrade @MIRROR_FLAGS 2>&1 | Select-Object -Last 1
}

Write-Host "`nStep 3/6: Install MCP servers" -ForegroundColor Magenta
$pkgs = @("one-search-mcp", "crw-mcp", "crw-mcp-win32-x64")
foreach ($pkg in $pkgs) {
    Write-Host "  Installing $pkg ..." -NoNewline
    npm install -g $pkg 2>&1 | Select-Object -Last 1
}

Write-Host "`nStep 4/6: Download nltk data" -ForegroundColor Magenta
python -c "import nltk; nltk.download('punkt', quiet=True); nltk.download('punkt_tab', quiet=True); print('  OK')"

Write-Host "`nStep 5/6: Configure Claude Code MCP" -ForegroundColor Magenta
if (Test-Path $SETTINGS) {
    Copy-Item $SETTINGS "$SETTINGS.backup"
    Write-Host "  Backed up settings.json"
}
python -c "import json,os; p=os.path.expanduser('~/.claude/settings.json'); os.makedirs(os.path.dirname(p),exist_ok=True); s=json.load(open(p)) if os.path.exists(p) else {}; s['mcpServers']={'one-search':{'command':'npx','args':['-y','one-search-mcp']},'crw':{'command':'npx','args':['-y','crw-mcp']}}; json.dump(s,open(p,'w'),indent=2,ensure_ascii=False); print('  MCP servers injected')"

Write-Host "`nStep 6/6: Verify" -ForegroundColor Magenta
python "$SCRIPT_DIR\verify.py"

Write-Host ""
Write-Host "Done! Restart Claude Code to activate MCP servers." -ForegroundColor Green
