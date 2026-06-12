# 🕷️ Ultimate Scraper Toolkit（终极爬虫工具包）

> 一条命令，让你的 Claude Code 拥有全网最强免费爬虫能力。

```bash
npx ultimate-scraper install
```

[English Docs](README.md)

---

## 这是什么？

一条命令安装 2026 年最强的**免费**网页爬虫工具矩阵。装完后，你的 Claude Code 可以直接搜索网络、抓取网页（静态/动态都行）、提取文章正文、把 PDF 转成 Markdown、全站爬取——全部免费，零 API Key，零注册。

## 装了什么？

| 工具 | 类型 | 能干什么 | 致谢上游 |
|------|------|----------|----------|
| **crawl4ai** | Python | LLM 友好爬虫（异步、隐身模式、JS 渲染） | [unclecode/crawl4ai](https://github.com/unclecode/crawl4ai) |
| **trafilatura** | Python | 网页正文精确提取 | [adbar/trafilatura](https://github.com/adbar/trafilatura) |
| **newspaper4k** | Python | 新闻文章解析（标题/作者/日期） | [AndyTheFactory/newspaper4k](https://github.com/AndyTheFactory/newspaper4k) |
| **markitdown** | Python | PDF/Word/PPT/Excel → Markdown | [microsoft/markitdown](https://github.com/microsoft/markitdown) |
| **httpx** | Python | 现代异步 HTTP 客户端 | [encode/httpx](https://github.com/encode/httpx) |
| **crw** | Python | fastCRW Python SDK | [us/crw](https://github.com/us/crw) |
| **one-search** | MCP | DuckDuckGo 免费搜索（不限量、无需 Key） | [yokingma/one-search-mcp](https://github.com/yokingma/one-search-mcp) |
| **crw** | MCP | fastCRW 爬虫（兼容 Firecrawl API） | [us/crw](https://github.com/us/crw) |

同时自动修改 `~/.claude/settings.json`，MCP Server 在每次打开 Claude Code 时自动加载。零手动配置。

---

## 前提条件

- **Python 3.10+** — [下载](https://www.python.org/downloads/)
- **Node.js 18+** — [下载](https://nodejs.org/)
- **Claude Code** — MCP 功能需要（Python 库可独立使用）

```bash
python --version   # 应该显示 3.10 或更高
node --version     # 应该显示 v18 或更高
```

---

## 三步上手

### 第一步：安装

```bash
npx ultimate-scraper install
```

脚本会自动：

1. 检查 Python + Node.js 环境
2. `pip install` 6 个爬虫库（国内自动走清华镜像）
3. `npm install -g` MCP Server（自动检测 Windows/macOS/Linux + arm64/x64）
4. 下载 nltk 分词数据
5. 把 MCP 配置注入 `~/.claude/settings.json`
6. 运行验证

### 第二步：验证

```bash
npx ultimate-scraper verify
```

看到 **10/10 通过** 就对了。

### 第三步：重启 Claude Code

关掉重开。MCP Server 自动加载。

---

## 怎么用

### 在 Claude Code 里（重启后）

直接用自然语言。MCP Server 在后台自动响应：

> *"帮我搜索 LangGraph 最新教程"*
> → OneSearch MCP 自动用 DuckDuckGo 搜索

> *"把 https://example.com 内容抓下来"*
> → crw MCP 返回干净 Markdown

> *"打开 https://app.example.com 截图"*
> → Playwright MCP 打开浏览器、渲染 JS、截图

### 在 Python 脚本里

```python
# ── 快速单页抓取 ──
import trafilatura
html = trafilatura.fetch_url("https://example.com")
text = trafilatura.extract(html)
print(text)


# ── 新闻文章（含元数据）──
from newspaper import Article
article = Article("https://example.com/news")
article.download(); article.parse()
print(article.title, article.authors, article.publish_date)


# ── LLM 友好爬虫（JS 渲染页）──
import asyncio
from crawl4ai import AsyncWebCrawler
async def main():
    async with AsyncWebCrawler() as crawler:
        result = await crawler.arun("https://example.com")
        print(result.markdown)
asyncio.run(main())


# ── 任意文档转 Markdown ──
from markitdown import MarkItDown
md = MarkItDown()
result = md.convert("report.pdf")
print(result.text_content)
```

---

## 场景速查

| 我想... | 用这个 |
|---------|--------|
| 静态网页 → Markdown | `curl r.jina.ai/URL`（最快） |
| JS 渲染的动态页面 | Playwright MCP 或 crawl4ai |
| 全站爬取 | crw MCP 或 crawl4ai |
| 提取文章正文 | trafilatura |
| 解析新闻（含作者/日期） | newspaper4k |
| PDF/Word/Excel → Markdown | markitdown |
| 免费搜索（无需 API Key） | OneSearch MCP |
| 技术文档检索 | Context7 MCP |
| 登录后抓取 | Playwright MCP |
| 社交媒体数据 | agent-reach（小红书/Twitter/Reddit 等） |
| GitHub 代码搜索 | `gh search`（Claude Code 内置） |

---

## 常见问题

**真的免费吗？**
是的。所有工具都是开源且免费的。不需要 API Key，不需要信用卡，没有调用次数限制。

**会拖慢电脑吗？**
不会。MCP Server 空闲时合计只占 ~50MB 内存。Python 库只有调用时才消耗资源。

**已经装过部分工具？**
可以安全地重复运行。安装脚本用 `--upgrade`，已最新就跳过。

**只想装 Python 库，不要 MCP？**
```bash
pip install crawl4ai trafilatura newspaper4k markitdown httpx crw
```

**会收集我的数据吗？**
不会。所有工具在本地运行。MCP Server 直接和目标网站通信，不经过任何第三方。

**怎么更新？**
```bash
npx ultimate-scraper install    # 重新运行即升级
```

---

## 卸载

```bash
npx ultimate-scraper uninstall
```

删除 Python 库（保留 markitdown 和 httpx）、npm 包、nltk 数据。Claude Code 配置不动。

---

## 致谢

本工具包基于以下优秀开源项目构建：

- **[unclecode](https://github.com/unclecode)** — Crawl4AI 作者，开源 LLM 爬虫之王（⭐57K）
- **[adbar](https://github.com/adbar)** — trafilatura 作者，网页正文提取的黄金标准
- **[AndyTheFactory](https://github.com/AndyTheFactory)** — newspaper4k 维护者
- **[Microsoft](https://github.com/microsoft/markitdown)** — markitdown，通用文档转换器
- **[us/crw](https://github.com/us/crw)** — fastCRW，Rust 编写的 Firecrawl 替代品
- **[yokingma](https://github.com/yokingma/one-search-mcp)** — OneSearch MCP，为 AI Agent 提供免费搜索
- **[Jina AI](https://jina.ai)** — Jina Reader，零代码 URL 转 Markdown
- **[LangChain](https://www.langchain.com)** — LangGraph，Agent 编排框架
- **[Mendable](https://firecrawl.dev)** — Firecrawl，LLM 友好爬虫的先驱
- **[Anthropic](https://www.anthropic.com)** — Claude Code 和 MCP 协议

如果你觉得这些工具好用，请去给他们点 Star，有余力可以赞助维护者。

---

## 许可

MIT — 随便用，别干坏事。

**请遵守目标网站的 robots.txt 和服务条款。**
