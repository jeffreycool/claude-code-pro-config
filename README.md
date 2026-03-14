# Claude Code Pro Config

**Professional-grade Claude Code configuration. Stop fighting defaults — get productive in 10 minutes.**

Claude Code is powerful out of the box, but it doesn't know your stack, your standards, or how you like to work. This config pack fixes that.

---

## What's Included (Free Starter Edition)

### Full-Stack Developer CLAUDE.md Profile

A complete, battle-tested configuration for React/Next.js + Node/Python developers:

- Tech stack context that Claude remembers across sessions
- Coding standards with TypeScript strict mode, naming conventions, error handling
- Frontend & backend best practices baked in
- API design conventions (REST, versioning, error shapes)
- Security rules (no secrets in code, parameterized queries, input validation)
- Debugging methodology (evidence-first, not guess-first)
- File organization patterns

### 3 Rules Templates

Modular rule files you drop into `~/.claude/rules/`:

| Rule File | What It Covers |
|-----------|---------------|
| **coding-standards.md** | TypeScript, Python, Go, SQL standards with good/bad examples |
| **git-workflow.md** | Conventional Commits, branch naming, PR process, review rules |
| **testing-policy.md** | Test pyramid, coverage targets, AAA pattern, anti-patterns |

### One-Command Installer

```bash
bash install.sh
```

Backs up your existing config, installs the profile and rules, and you're ready to go.

### Quick Start Guide

Step-by-step setup instructions in `guides/quick-start.md`.

---

## Quick Start

```bash
# Clone this repo
git clone https://github.com/jeffreycool/claude-code-pro-config.git
cd claude-code-pro-config

# Run the installer
bash install.sh

# Start Claude Code — it now knows your stack
claude
```

---

## Before & After

**Before:**
> You: "Review this function"
> Claude: *generic review, suggests jQuery, doesn't know you use TypeScript strict mode*

**After (with Pro Config):**
> You: "Review this function"
> Claude: *flags the missing null check on line 12, suggests parameterized query with your ORM syntax, notes the function exceeds 40-line limit from your coding standards*

---

## Get the Full Pro Version

The free Starter edition gives you a solid foundation. **The Pro version takes it to another level:**

| Feature | Starter (Free) | Pro ($19) |
|---------|:-:|:-:|
| Full-Stack Dev profile | :white_check_mark: | :white_check_mark: |
| Data Scientist profile | | :white_check_mark: |
| DevOps Engineer profile | | :white_check_mark: |
| Indie Hacker profile | | :white_check_mark: |
| Team Lead profile | | :white_check_mark: |
| Coding Standards rules | :white_check_mark: | :white_check_mark: |
| Git Workflow rules | :white_check_mark: | :white_check_mark: |
| Testing Policy rules | :white_check_mark: | :white_check_mark: |
| Security Policy rules | | :white_check_mark: |
| Code Review Checklist | | :white_check_mark: |
| 7 Skill templates (`/commit`, `/debug`, `/pr-review`, `/refactor`, `/test-gen`, `/arch-review`, `/incident`) | | :white_check_mark: |
| 3 Automation Hooks (secret detection, auto-format, session saver) | | :white_check_mark: |
| MCP Setup Guide | | :white_check_mark: |
| Customization Guide | | :white_check_mark: |

### [Get the Pro version on Gumroad ->](YOUR_GUMROAD_LINK)

---

## File Structure

```
claude-code-pro-config/
├── README.md
├── install.sh                   # One-command installer
├── templates/
│   ├── claude-md/
│   │   └── full-stack-dev.md    # Full-stack developer CLAUDE.md
│   └── rules/
│       ├── coding-standards.md  # Language-specific coding rules
│       ├── git-workflow.md      # Branch, commit, PR conventions
│       └── testing-policy.md    # Test pyramid, coverage, patterns
└── guides/
    └── quick-start.md           # Setup instructions
```

---

## How It Works

Claude Code reads `~/.claude/CLAUDE.md` and `~/.claude/rules/*.md` at the start of every session. These files act as persistent instructions that shape how Claude writes code, reviews PRs, handles errors, and follows your team's conventions.

This project gives you professionally-written, production-tested versions of these files so you don't have to write them from scratch.

**Key concepts:**
- **CLAUDE.md** — Your main configuration file. Sets the tone, defines your stack, and establishes coding principles.
- **Rules** — Modular files for specific domains (git, testing, standards). Claude loads all `*.md` files in `~/.claude/rules/` automatically.
- **Skills** (Pro) — Slash commands like `/commit` and `/debug` that trigger specialized workflows.
- **Hooks** (Pro) — Shell scripts that run automatically on Claude events (pre-commit checks, auto-formatting).

---

## FAQ

**Does this work with Claude Code CLI and Claude Desktop?**
Yes. The templates work wherever Claude Code is used.

**What if my stack is different?**
The profiles are starting points. The full-stack-dev profile covers React/Next.js + Node/Python, but the patterns apply to any stack. Just update the tech stack section.

**Can I use this in a team?**
Yes — the Pro version includes a Team Lead profile designed for engineering team contexts.

**What's the difference between free and Pro?**
Free gives you one profile + 3 rule files — enough to significantly improve your Claude Code experience. Pro adds 4 more role-specific profiles, security & review rules, 7 skill templates (slash commands), automation hooks, and detailed guides.

---

## Contributing

Found a bug in a template? Have a suggestion? Open an issue or PR.

---

## License

MIT License — see [LICENSE](LICENSE) for details.

---

**Built by a developer who uses Claude Code every day, for real projects and real production systems.**

### [Get the full Pro version ->](YOUR_GUMROAD_LINK)
