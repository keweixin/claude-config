---
name: browser-automation-mcp
description: 浏览器自动化优先使用MCP
type: feedback
originSessionId: 1748bf01-0207-40eb-93b8-11cca24433a2
---
# 浏览器自动化优先使用 MCP

**规则:** 以后浏览器自动化相关任务，优先使用 MCP 工具而非手动编写 Playwright/Puppeteer 脚本。

**为什么:** 用户明确要求使用 MCP 进行浏览器自动化，MCP 可以提供更直接、更原生的浏览器控制能力。

**如何应用:**
- 当用户提到浏览器操作（打开网页、点击、填表、截图、爬取等）时，优先查找/配置可用的 MCP 工具
- 如果当前没有 MCP 可用，主动建议用户安装相关 MCP server（如 Playwright MCP、Browser Tools MCP 等）
- 不再默认生成独立脚本，而是优先通过 MCP 扩展实现
