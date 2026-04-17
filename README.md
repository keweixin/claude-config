# Claude Code Configuration

My personal Claude Code configuration files, managed and version-controlled.

## Directory Structure

```
~/.claude/
├── CLAUDE.md              # Global behavioral rules
├── CLAUDE.local.md        # Local machine-specific config (iron rules, workflows)
├── settings.json          # Claude Code settings
├── settings.local.json    # Local settings (hooks, permissions)
├── config.json            # Core config
├── project-config.json    # Project-level config
│
├── rules/                 # Coding standards & guidelines
│   ├── CLAUDE.md          # Security hardening rules
│   ├── README.md          # Rules structure & installation guide
│   └── common/            # Language-agnostic rules
│       ├── agents.md      # Agent orchestration
│       ├── coding-style.md
│       ├── code-review.md
│       ├── development-workflow.md
│       ├── git-workflow.md
│       ├── hooks.md
│       ├── patterns.md
│       ├── performance.md
│       ├── security.md
│       └── testing.md
│
├── agents/                # 47 agent definitions
│   ├── architect.md
│   ├── code-reviewer.md
│   ├── security-reviewer.md
│   ├── tdd-guide.md
│   └── ...                # Language-specific reviewers & builders
│
├── skills/                # 192 skill definitions
│   └── <skill-name>/
│       ├── SKILL.md       # Skill definition & instructions
│       └── ...
│
├── commands/              # 71 slash commands
│   └── <command>.md       # Command definitions
│
├── hooks/                 # Git hooks & automation
│   ├── hooks.json
│   └── performance/
│
├── mcp-configs/           # MCP server configurations
│   └── mcp-servers.json   # (secrets replaced with placeholders)
│
├── profiles/              # User profiles
├── schemas/               # JSON schemas for validation
├── scripts/               # Utility scripts
├── contexts/              # Context templates
├── examples/              # Example configurations
├── project-templates/     # Project scaffolding templates
├── docs/                  # Documentation & guides
└── plugins/               # Plugin configurations
```

## Setup

### Prerequisites

- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code)
- Node.js (for MCP servers)

### Installation

```bash
# Clone this repo to ~/.claude (backup existing config first!)
cp -r ~/.claude ~/.claude.backup
git clone https://github.com/keweixin/claude-config.git ~/.claude
```

### MCP Server Secrets

Before using MCP servers, copy and fill in your own API keys:

```bash
cp mcp-configs/mcp-servers.json mcp-configs/mcp-servers.json.local
# Edit mcp-configs/mcp-servers.json with your real tokens
```

Required secrets:
- `GITHUB_PERSONAL_ACCESS_TOKEN` - GitHub PAT for repo operations
- `EXA_API_KEY` - Exa API key for web search

## Key Features

### Multi-Language Rules
Language-specific coding standards for TypeScript, Python, Go, Rust, Swift, PHP, Kotlin, Java, C++, Perl, C#.

### Agent System
47 pre-configured agents for code review, security analysis, TDD, build error resolution, and more.

### Skills Library
192 skills covering frontend patterns, backend architecture, testing frameworks, and domain-specific workflows.

### Security
- Zero-trust architecture principles
- Mandatory secret scanning before commits
- OWASP Top 10 prevention
- Automated security review via agents

## Excluded from Repo

The following are excluded via `.gitignore`:

| Category | Reason |
|----------|--------|
| `.credentials.json` | Authentication credentials |
| `*.jsonl` (projects/) | Session conversation history |
| `sessions/`, `session-data/` | Session state |
| `*.log` | Log files |
| `backups/` | Backup files |
| `plugins/cache/`, `plugins/marketplaces/` | Plugin cache (large) |
| `debug/`, `file-history/` | Debug & history data |

## License

Personal configuration - use at your own risk.
