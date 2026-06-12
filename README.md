# 🕷️ Ultimate Scraper Toolkit

> One command. All the free web scraping power your Claude Code deserves.

```bash
npx ultimate-scraper install
```

[中文文档](README.zh-CN.md)

---

## What Is This?

A one-command toolkit that installs the strongest **free** web scraping tools available in 2026. After running the install command, your Claude Code can search the web, scrape any page (static or JS-rendered), extract clean text from articles, convert documents to Markdown, and crawl entire websites — all without paying or signing up for any API key.

## What You Get

| Tool | Type | What It Does | Credit |
|------|------|-------------|--------|
| **crawl4ai** | Python | LLM-friendly web crawler (async, stealth mode, JS rendering) | [unclecode/crawl4ai](https://github.com/unclecode/crawl4ai) |
| **trafilatura** | Python | Precision text extraction from web pages | [adbar/trafilatura](https://github.com/adbar/trafilatura) |
| **newspaper4k** | Python | News article parsing with title/author/date metadata | [AndyTheFactory/newspaper4k](https://github.com/AndyTheFactory/newspaper4k) |
| **markitdown** | Python | Convert PDF/Word/PPT/Excel to Markdown | [microsoft/markitdown](https://github.com/microsoft/markitdown) |
| **httpx** | Python | Modern async HTTP client | [encode/httpx](https://github.com/encode/httpx) |
| **crw** | Python | fastCRW Python SDK | [us/crw](https://github.com/us/crw) |
| **one-search** | MCP | DuckDuckGo search — unlimited, free, no API key | [yokingma/one-search-mcp](https://github.com/yokingma/one-search-mcp) |
| **crw** | MCP | fastCRW crawler — Firecrawl-compatible API | [us/crw](https://github.com/us/crw) |

Your `~/.claude/settings.json` is auto-configured so MCP servers load in every Claude Code session. No manual steps.

---

## Prerequisites

- **Python 3.10+** — [Download](https://www.python.org/downloads/)
- **Node.js 18+** — [Download](https://nodejs.org/)
- **Claude Code** — for MCP features (Python libraries work without it)

```bash
python --version   # should be 3.10 or higher
node --version     # should be v18 or higher
```

---

## Quick Start

### Step 1: Install

```bash
npx ultimate-scraper install
```

The installer automatically:

1. Checks Python + Node.js
2. Installs 6 Python scraping libraries (uses Tsinghua mirror if you're in China)
3. Installs MCP servers globally via npm
4. Downloads nltk tokenization data
5. Injects MCP config into `~/.claude/settings.json`
6. Runs verification

### Step 2: Verify

```bash
npx ultimate-scraper verify
```

You should see **10/10 passed**.

### Step 3: Restart Claude Code

Close and reopen Claude Code. The MCP servers load automatically.

---

## How to Use

### In Claude Code (after restart)

Just talk normally. The MCP servers work behind the scenes:

> *"Search the web for LangGraph best practices"*
> → OneSearch MCP searches DuckDuckGo

> *"Scrape this page: https://example.com/article"*
> → crw MCP returns clean Markdown

> *"Open https://app.example.com and take a screenshot"*
> → Playwright MCP handles the JS-rendered page

### In Python Scripts

```python
# ── Quick single-page scrape ──
import trafilatura
html = trafilatura.fetch_url("https://example.com")
text = trafilatura.extract(html)
print(text)


# ── News article with metadata ──
from newspaper import Article
article = Article("https://example.com/news")
article.download(); article.parse()
print(article.title, article.authors, article.publish_date)


# ── LLM-friendly JS-page crawl ──
import asyncio
from crawl4ai import AsyncWebCrawler
async def main():
    async with AsyncWebCrawler() as crawler:
        result = await crawler.arun("https://example.com")
        print(result.markdown)
asyncio.run(main())


# ── Convert any document to Markdown ──
from markitdown import MarkItDown
md = MarkItDown()
result = md.convert("report.pdf")
print(result.text_content)
```

---

## Tool Selection Guide

| I want to... | Use this |
|-------------|----------|
| Scrape a static page → Markdown | `curl r.jina.ai/URL` (fastest) |
| Scrape a JS-heavy page | Playwright MCP or crawl4ai |
| Crawl an entire site | crw MCP or crawl4ai |
| Extract clean article text | trafilatura |
| Parse a news article with metadata | newspaper4k |
| Convert PDF/Word/Excel to Markdown | markitdown |
| Search the web (free, no key) | OneSearch MCP |
| Search technical docs | Context7 MCP |
| Log into a site and scrape | Playwright MCP |
| Scrape social media | agent-reach (Xiaohongshu, Twitter, Reddit…) |
| Search GitHub code | `gh search` (built into Claude Code) |

---

## FAQ

**Is this really free?**
Yes. Every tool is open-source. No API keys. No credit card. No rate limits (Jina Reader has fair-use limits).

**Will it slow down my computer?**
No. MCP servers use ~50MB RAM combined at idle. Python libraries only consume resources when actively scraping.

**I already have some tools installed.**
Safe to re-run. The installer upgrades what's there and skips what's current.

**What if I only want the Python libraries?**
```bash
pip install crawl4ai trafilatura newspaper4k markitdown httpx crw
```

**Does it collect my data?**
No. Everything runs locally. MCP servers talk directly to target websites.

**How do I update?**
```bash
npx ultimate-scraper install    # re-run to upgrade
```

---

## Uninstall

```bash
npx ultimate-scraper uninstall
```

Removes Python libs (keeps markitdown/httpx), npm packages, and nltk data. Claude Code settings are preserved.

---

## Acknowledgements

This toolkit stands on the shoulders of incredible open-source projects:

- **[unclecode](https://github.com/unclecode)** — Crawl4AI, the open-source LLM crawler (⭐57K)
- **[adbar](https://github.com/adbar)** — trafilatura, the gold standard for web text extraction
- **[AndyTheFactory](https://github.com/AndyTheFactory)** — newspaper4k maintainer
- **[Microsoft](https://github.com/microsoft/markitdown)** — markitdown, universal document converter
- **[us/crw](https://github.com/us/crw)** — fastCRW, the Rust-powered Firecrawl alternative
- **[yokingma](https://github.com/yokingma/one-search-mcp)** — OneSearch MCP, free search for AI agents
- **[Jina AI](https://jina.ai)** — Jina Reader, zero-code URL-to-Markdown
- **[LangChain](https://www.langchain.com)** — LangGraph, agent orchestration framework
- **[Mendable](https://firecrawl.dev)** — Firecrawl, pioneer of LLM-ready web scraping
- **[Anthropic](https://www.anthropic.com)** — Claude Code and the MCP protocol

If you find these tools useful, please star their repos and consider supporting the maintainers.

---

## License

MIT — use freely, distribute freely, modify freely.

**Always respect `robots.txt` and website Terms of Service.**
