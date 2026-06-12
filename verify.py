#!/usr/bin/env python3
"""Ultimate Scraper Toolkit — Install Verification"""
import sys, os, json, subprocess

# Fix Windows GBK encoding
if sys.platform == "win32":
    try: sys.stdout.reconfigure(encoding="utf-8")
    except: pass

OK = "[OK]"
FAIL = "[FAIL]"
WARN = "[WARN]"

def success(msg): print(f"  {OK}  {msg}")
def fail(msg):    print(f"  {FAIL} {msg}")
def warn(msg):    print(f"  {WARN} {msg}")
def title(msg):   print(f"\n{'='*50}\n  {msg}\n{'='*50}")

fails = 0
warns = 0

# ── Python Libraries ────────────────────
title("Python Libraries")

libs = {
    "crawl4ai":    "LLM-friendly crawler",
    "trafilatura": "Web text extraction",
    "newspaper":   "News article parser (newspaper4k)",
    "markitdown":  "Multi-format to Markdown",
    "httpx":       "Async HTTP client",
    "crw":         "fastCRW Python SDK",
}

for mod, desc in libs.items():
    try:
        __import__(mod)
        success(f"import {mod:20s} — {desc}")
    except ImportError:
        fail(f"import {mod:20s} — NOT INSTALLED")
        fails += 1

# ── NLP Data ────────────────────────────
title("NLP Data (nltk)")

try:
    from nltk.tokenize import word_tokenize
    tokens = word_tokenize("Hello World. This is a test.")
    assert len(tokens) == 8, f"Expected 8 tokens, got {len(tokens)}"
    success(f"punkt tokenization OK ({len(tokens)} tokens)")
except Exception as e:
    warn(f"punkt — {e}")
    warns += 1

# ── MCP Binaries ────────────────────────
title("MCP Server Binaries")

mcp_bins = {
    "one-search-mcp": "DuckDuckGo Search MCP",
    "crw-mcp": "fastCRW Crawler MCP",
}

for binary, desc in mcp_bins.items():
    found = False

    # Check PATH
    for p in os.environ.get("PATH", "").split(os.pathsep):
        names = [binary, f"{binary}.cmd", f"{binary}.exe", f"{binary}.bat"]
        for name in names:
            if os.path.exists(os.path.join(p, name)):
                success(f"{binary:25s} — {desc}")
                found = True
                break
        if found:
            break

    if not found:
        # Check npm global bin
        try:
            npm_root = subprocess.run(
                ["npm", "root", "-g"], capture_output=True, text=True
            ).stdout.strip()
            npm_bin = os.path.join(os.path.dirname(npm_root), "")
            for ext in ["", ".cmd", ".exe"]:
                if os.path.exists(os.path.join(npm_bin, binary + ext)):
                    success(f"{binary:25s} — {desc}")
                    found = True
                    break
        except:
            pass

    if not found:
        fail(f"{binary:25s} — NOT FOUND")
        fails += 1

# ── settings.json ───────────────────────
title("Claude Code MCP Config")

settings_path = os.path.expanduser("~/.claude/settings.json")
if os.path.exists(settings_path):
    try:
        with open(settings_path, encoding="utf-8") as f:
            cfg = json.load(f)
        mcp = cfg.get("mcpServers", {})
        if "one-search" in mcp and "crw" in mcp:
            success("settings.json — one-search + crw configured")
        elif "one-search" in mcp or "crw" in mcp:
            warn("settings.json — partial config (missing one)")
            warns += 1
        else:
            warn("settings.json — mcpServers not configured")
            warns += 1
    except json.JSONDecodeError:
        fail("settings.json — Invalid JSON")
        fails += 1
else:
    warn("settings.json — file not found")
    warns += 1

# ── Live Scrape Test ────────────────────
title("Live Scrape Test")

try:
    import trafilatura
    html = "<html><body><article><h1>Test</h1><p>Hello from Ultimate Scraper Toolkit!</p></article></body></html>"
    text = trafilatura.extract(html)
    assert "Ultimate Scraper Toolkit" in text
    success(f"trafilatura scrape — {repr(text[:55])}")
except Exception as e:
    fail(f"trafilatura scrape — {e}")
    fails += 1

# ── Summary ─────────────────────────────
title("Summary")

total_tests = 6 + 1 + 2 + 1 + 1  # libs + nltk + mcp + settings + scrape
passed = total_tests - fails
print(f"  Passed: {passed}/{total_tests}")
if fails > 0:
    print(f"  Failed: {fails}")
if warns > 0:
    print(f"  Warnings: {warns}")
print()

if fails == 0 and warns == 0:
    print("  All tests passed! Scraper toolkit is ready.")
elif fails == 0:
    print("  Core functionality OK. Restart Claude Code to activate MCP servers.")
else:
    print(f"  Please fix {fails} failure(s) and re-run verify.py")

sys.exit(0 if fails == 0 else 1)
