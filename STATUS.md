# 🕷️ Claude Code 爬虫能力总表

> 最后更新：2026-06-10  
> 自动安装完成后状态

---

## ✅ 已安装 & 可用

### Python 库（本地脚本/notebook 使用）

| 库 | 版本 | 用途 | 命令 |
|----|------|------|------|
| **crawl4ai** | 0.8.9 | 🏆 开源最强 LLM 友好爬虫框架 | `python -c "import crawl4ai"` |
| **trafilatura** | 2.1.0 | 正文提取（新闻/文章/博客） | `python -c "import trafilatura"` |
| **newspaper4k** | 0.9.4.1 | 新闻文章解析（含元数据） | `python -c "import newspaper"` |
| **markitdown** | 0.1.6 | 多格式→Markdown 转换 | `python -c "import markitdown"` |
| **httpx** | 0.28.1 | 异步 HTTP 客户端 | `python -c "import httpx"` |
| **lxml** | 6.1.1 | HTML/XML 解析引擎 | — |
| **beautifulsoup4** | 4.14.3 | HTML 解析 | — |
| **nltk** | 3.9.4 | NLP 文本处理 | — |

### Claude Code 内置

| 工具 | 方式 | 说明 |
|------|------|------|
| **WebFetch** | 内置工具 | 抓取网页 → Markdown + 可提问 |
| **WebSearch** | 内置工具 | 全网搜索 |
| **Jina Reader** | `curl https://r.jina.ai/URL` | 任意 URL → 干净 Markdown |

### MCP Server

| MCP Server | 状态 | 说明 |
|------------|------|------|
| **Playwright** | ✅ 已装插件 | 完整浏览器自动化（导航/截图/点击/填表/JS执行/网络抓包） |
| **Firecrawl** | ✅ 已装插件 | 全功能爬虫平台（需 API Key 激活） |
| **Context7** | ✅ 已装插件 | 最新技术文档 + 代码示例检索 |
| **OneSearch** | ✅ | DuckDuckGo 搜索（无限免费，免 API Key）|
| **crw (fastCRW)** | ✅ | Rust 超轻量爬虫（Python SDK + MCP Server）|

### agent-reach 技能（13 平台）

| Channel | 用途 |
|---------|------|
| Exa AI | AI 语义搜索（技术/代码） |
| Jina Reader | 网页→Markdown |
| GitHub CLI | 代码仓库搜索 |
| 小红书 | 笔记搜索/阅读 |
| Twitter/X | 推文搜索 |
| Reddit | 帖子和评论 |
| YouTube/B站 | 视频字幕提取 |
| LinkedIn | 职位/公司搜索 |
| RSS | 博客订阅源 |

---

## ⚠️ 已知问题

| 问题 | 详情 | 影响 |
|------|------|------|
| lxml 版本冲突 | crawl4ai 要 ~5.3，trafilatura 要 >=6.1.1。当前保留 6.1.1 | crawl4ai 可能警告，实际功能正常 |
| nltk punkt 数据 | GitHub raw 被墙，未下载 | 不影响 trafilatura/newspaper4k 核心功能 |
| fastCRW | 无 Windows 预编译二进制，也无 Rust 工具链 | 跳过，OneSearch + Firecrawl 填补 |

---

## 🔑 可选增强（免费注册 API Key）

| 工具 | 注册地址 | 免费额度 | 配置命令 |
|------|----------|----------|----------|
| **Tavily** | https://app.tavily.com | 1,000次/月 | `npx -y tavily-mcp` + API Key |
| **Brave Search** | https://brave.com/search/api/ | 2,000次/月 | `npx -y @anthropic-ai/brave-search-mcp` + API Key |
| **Firecrawl** | https://firecrawl.dev | 500 credits | 已有插件，设 `FIRECRAWL_API_KEY` 环境变量 |

---

## 🎯 场景速查

```
                    ┌─────────────────────────────────────┐
                    │     需要什么？                        │
                    └──────────┬──────────────────────────┘
                               │
          ┌────────────────────┼────────────────────────┐
          ▼                    ▼                         ▼
    快速抓单页           全站深度爬取              交互/登录页面
          │                    │                         │
          ▼                    ▼                         ▼
  WebFetch / Jina        crawl4ai (脚本)        Playwright MCP
  Reader (秒级)          Firecrawl (平台)       Spectrawl (平台)
```

| 场景 | 首选工具 | 备选 |
|------|----------|------|
| 静态页 → Markdown | `curl r.jina.ai/URL` | WebFetch |
| JS 动态页 | Playwright MCP | crawl4ai |
| 全站爬取 | Firecrawl / crawl4ai | — |
| 登录后页面 | Playwright MCP | — |
| 新闻正文提取 | trafilatura / newspaper4k | — |
| 文档→Markdown | markitdown | — |
| 技术文档查询 | Context7 MCP | Exa Search |
| 社交媒体数据 | agent-reach (小红书/Twitter/Reddit等) | — |
| GitHub 代码搜索 | `gh search` (agent-reach) | WebSearch |
| 免费语义搜索 | OneSearch MCP (DDG) | Exa |
