# CLAUDE.md — Ultimate Scraper Toolkit（爬虫大杂烩）

> 项目级指令。Cub 和所有 Worker 启动后先读此文件定位全局上下文。

## 产品信息

- **产品名**：Ultimate Scraper Toolkit（爬虫大杂烩）
- **一句话**：一条命令安装全网最强免费爬虫工具矩阵——搜索、抓取、文档转换，零 API Key
- **目标用户**：Claude Code 用户、AI Agent 开发者
- **定价锚点**：完全免费开源（MIT）
- **npm**：`npx ultimate-scraper install`（v1.0.0）
- **GitHub**：https://github.com/JIANGXIADADAO/ultimate-scraper.git

## 产品周期阶段

```
Scout  →  Designer  →  Builder  →  Tester  →  Seller  →  Cub 用户模拟  →  发布
```

| 阶段 | Worker | 状态 | 产出 |
|------|--------|------|------|
| 找方向+验证 | Scout | ✅ 已完成（快速验证） | 工具选型矩阵 |
| 设计 | Designer | ✅ 已完成（快速设计） | install.sh / verify.py / mcp-servers.json |
| 开发 | Builder | ✅ 已完成 | install.sh + install.ps1 / uninstall.sh + uninstall.ps1 / verify.py |
| 测试 | Tester | ✅ 已完成 | verify.py（10 项检查） |
| 封版+文档 | Seller | ✅ 已完成 | README.md + README.zh-CN.md（中英保姆级）/ npm publish / STATUS.md |
| 用户模拟 | Cub | ⏳ 待激活 | 模拟新用户逐条验证 README 三路径 |
| 分发运营 | Seller | ⏳ 待激活 | ProductHunt / Reddit / HN / 知乎 / 掘金 / V2EX |

### Cub 用户模拟测试

**时机**：Seller 完成 README 后、正式分发前。

**Cub 做什么**：
1. 假装自己是第一次用的新用户。删掉所有配置、token、缓存
2. 打开 README，从 Quick Start 第一步开始逐条执行
3. 每条路径都走：零配置路径 → 有 API key 路径 → 有 GitHub PR 路径 → 发布路径
4. 需要 token 时找用户要（不自己造）
5. 每一步记录：命令是否成功、输出是否符合预期、有没有困惑

**判定标准**：
- 每条 README 中的命令都能成功执行
- 每个"你会看到"的输出和实际一致（格式、关键字段）
- 任何降级/跳过/失败都有明确提示告诉用户发生了什么
- 新手按 README 操作无需任何额外知识

**发现问题 →** 回传对应 Worker 修复，修完 Cub 再测。全部通过 → 绿灯发布。

## 已安装工具矩阵

| 工具 | 类型 | 用途 |
|------|------|------|
| crawl4ai | Python | LLM 友好爬虫（异步、隐身、JS 渲染） |
| trafilatura | Python | 网页正文精确提取 |
| newspaper4k | Python | 新闻文章解析（标题/作者/日期） |
| markitdown | Python | PDF/Word/PPT/Excel → Markdown |
| httpx | Python | 现代异步 HTTP 客户端 |
| crw | Python | fastCRW Python SDK |
| one-search | MCP | DuckDuckGo 免费搜索 |
| crw | MCP | fastCRW 爬虫（Firecrawl 兼容） |

## 已知问题（来自 STATUS.md）

| 问题 | 影响 |
|------|------|
| lxml 版本冲突（crawl4ai ~5.3 vs trafilatura >=6.1.1） | crawl4ai 可能警告，功能正常 |
| nltk punkt 数据 GitHub 被墙 | 不影响 trafilatura/newspaper4k 核心功能 |
| fastCRW 无 Windows 预编译二进制 | 跳过，OneSearch + Firecrawl 填补 |

## 目录结构

```
projects/爬虫大杂烩/
├── CLAUDE.md                     ← 本文件
├── .gitignore
├── .claude/
│   └── settings.json             ← PostToolUse auto-commit hook
├── README.md                     ← 英文保姆级文档
├── README.zh-CN.md               ← 中文保姆级文档
├── STATUS.md                     ← 爬虫能力总表 + 已知问题 + 场景速查
├── install.sh                    ← Mac/Linux 一键安装
├── install.ps1                   ← Windows 一键安装
├── uninstall.sh                   ← Mac/Linux 卸载
├── uninstall.ps1                  ← Windows 卸载
├── verify.py                     ← 安装验证（10 项检查）
├── mcp-servers.json              ← MCP 配置模板
├── briefs/
├── src/
└── tools/                        ← 项目自有工具脚本
```

## 硬约束（所有 Worker 通用）

- `wiki/`：所有 Worker 只读。Cub 是唯一维护者
- `inboxes/`：每个 Worker 只能写自己的文件
- Worker 之间不直接通信——通过 briefs/ 和用户传递信息
- 同项目其他 Worker 的子目录：只读（自己的目录除外）

## 共享记忆

- 导航：`../../wiki/index.md`
- 模板来源：`../../agents/templates/`
- 踩坑上报：`../../inboxes/<role>.md`
- 公司工具目录：`../../tools/`

## 断点规则

- 存档：每个 Worker 在自己 CLAUDE.md 末尾写入 `<!-- ROLE:RESUME -->` 标记块
- 恢复：下次启动时检测标记块 → 读出 → 删除 → 继续
- 关键：读后即删，避免过期断点残留

## Git 与操作日志

本项目使用 Git 作为操作日志引擎：

- **自动**：`.claude/settings.json` 的 PostToolUse hook，每次 Write/Edit 自动 `[auto]` commit
- **语义**：Worker 完成交付时手动 `git commit -m "[seller] npm publish v1.0.0"`

### Commit 标签约定

| 标签 | 使用角色 |
|------|---------|
| `[scout]` | Scout 交付 |
| `[designer]` | Designer 交付 |
| `[builder]` | Builder 功能完成 |
| `[tester]` | Tester 测试完成 |
| `[seller]` | Seller 发布完成 |
