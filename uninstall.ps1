# Ultimate Scraper Toolkit — Windows 卸载
# 用法: powershell -ExecutionPolicy Bypass -File uninstall.ps1

Write-Host "╔══════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║   🧹 Ultimate Scraper Toolkit Uninstaller    ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

$SETTINGS = "$env:USERPROFILE\.claude\settings.json"

Write-Host "Step 1/4: Remove Python libraries" -ForegroundColor Magenta
$libs = @("crawl4ai", "trafilatura", "newspaper4k", "crw")
foreach ($lib in $libs) {
    Write-Host "  Removing $lib ..." -NoNewline
    pip uninstall -y $lib 2>&1 | Select-Object -Last 1
}
Write-Host "  (markitdown, httpx kept — commonly used by other tools)"

Write-Host "`nStep 2/4: Remove MCP servers" -ForegroundColor Magenta
$pkgs = @("one-search-mcp", "crw-mcp", "crw-mcp-win32-x64")
foreach ($pkg in $pkgs) {
    Write-Host "  Removing $pkg ..." -NoNewline
    npm uninstall -g $pkg 2>&1 | Select-Object -Last 1
}

Write-Host "`nStep 3/4: Clean nltk data" -ForegroundColor Magenta
Remove-Item -Recurse -Force "$env:USERPROFILE\AppData\Roaming\nltk_data" -ErrorAction SilentlyContinue
Write-Host "  Removed nltk_data"

Write-Host "`nStep 4/4: Clean Claude Code MCP config" -ForegroundColor Magenta
if (Test-Path $SETTINGS) {
    Write-Host "  MCP config kept in settings.json (safe to leave)"
    Write-Host "  To remove, delete 'mcpServers' block from: $SETTINGS"
}

Write-Host "`nDone. Python libs, npm packages, and nltk data removed." -ForegroundColor Green
Write-Host "Markitdown, httpx, and Claude Code plugins kept as they are general-purpose." -ForegroundColor Yellow
