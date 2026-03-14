# Quick Start Guide

Get Claude Code configured for maximum productivity in under 10 minutes.

---

## Option A: One-Command Install (Recommended)

```bash
# Download and run the installer
curl -fsSL https://your-gumroad-url/install.sh | bash
```

The script will:
1. Ask you to choose a profile (full-stack, data-scientist, devops, indie-hacker, team-lead)
2. Copy the appropriate CLAUDE.md to `~/.claude/`
3. Install all rule files to `~/.claude/rules/`
4. Install skill files to `~/.claude/skills/`
5. Set up hook scripts in `~/.claude/hooks/`

---

## Option B: Manual Setup

### Step 1: Install Your CLAUDE.md
Pick the profile that matches your role:

| Profile | Best for |
|---------|----------|
| `full-stack-dev` | React/Next.js + Node/Python backend developers |
| `data-scientist` | ML engineers, analysts, data engineers |
| `devops-engineer` | Platform, SRE, infrastructure engineers |
| `indie-hacker` | Solo founders building SaaS products |
| `team-lead` | Engineering managers, tech leads |

```bash
# Copy your chosen profile
cp templates/claude-md/full-stack-dev.md ~/.claude/CLAUDE.md

# Open it and fill in your project context
nano ~/.claude/CLAUDE.md  # or your preferred editor
```

### Step 2: Install Rules
```bash
mkdir -p ~/.claude/rules
cp templates/rules/*.md ~/.claude/rules/
```

### Step 3: Install Skills
```bash
mkdir -p ~/.claude/skills
cp templates/skills/*.md ~/.claude/skills/
```

### Step 4: Set Up Hooks (Optional)
```bash
mkdir -p ~/.claude/hooks
cp templates/hooks/*.sh ~/.claude/hooks/
chmod +x ~/.claude/hooks/*.sh
```

Then add to `~/.claude/settings.json`:
```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/pre-commit-quality.sh"
          }
        ]
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Write|Edit",
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/post-edit-format.sh"
          }
        ]
      }
    ],
    "Stop": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "~/.claude/hooks/session-save.sh"
          }
        ]
      }
    ]
  }
}
```

---

## Step 5: Personalize Your CLAUDE.md

Open `~/.claude/CLAUDE.md` and update:

1. **Tech Stack Context** — specify your actual languages and frameworks
2. **Project Context** (indie-hacker profile) — describe your product
3. **Team Context** (team-lead profile) — describe your team size and process
4. **Rules references** — keep only the `@rules/*.md` that apply to you

---

## Verify the Setup

Start a new Claude Code session and run:
```
/config
```

Claude will confirm it has loaded your CLAUDE.md and list the active rules.

Or simply ask:
> "What rules are you following in this session?"

---

## Using Skills

Skills are invoked with `/skill-name`. Try these:

```
/commit          — Smart commit with Conventional Commits format
/pr-review       — Review or create a pull request
/debug           — Systematic debugging guide
/refactor        — Safe code refactoring
/test-gen        — Generate comprehensive test suite
/arch-review     — Architecture evaluation and ADR writing
/incident        — Incident response and post-mortem
```

---

## Next Steps

- Read [customization.md](./customization.md) to adapt templates to your workflow
- Read [mcp-setup.md](./mcp-setup.md) to add powerful MCP server integrations
- Star the repo / follow for updates: new templates added regularly
