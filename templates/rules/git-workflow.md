# Git Workflow Rules

## Branch Strategy

### Branch Naming
```
feat/short-description        # New features
fix/issue-number-description  # Bug fixes
chore/what-you-are-doing      # Maintenance, deps, config
docs/what-you-documented      # Documentation only
refactor/what-you-changed     # Code improvements, no behavior change
hotfix/critical-issue         # Production emergency fixes
```

### Protected Branches
- `main` / `master`: production; no direct pushes
- `develop` (if using Gitflow): integration branch; no direct pushes
- All changes via Pull Request

## Commit Message Format (Conventional Commits)

```
<type>(<scope>): <short summary>

[optional body]

[optional footer: breaking changes, issue refs]
```

### Types
| Type | When to use |
|------|-------------|
| `feat` | New feature for the user |
| `fix` | Bug fix for the user |
| `refactor` | Code change that's not a fix or feature |
| `test` | Adding or fixing tests |
| `docs` | Documentation only |
| `chore` | Build, CI, dependency updates |
| `perf` | Performance improvement |
| `revert` | Reverting a previous commit |

### Good Commit Examples
```
feat(auth): add OAuth2 login with Google

fix(cart): prevent negative quantities on item removal

refactor(api): extract validation logic into middleware

chore(deps): bump lodash from 4.17.20 to 4.17.21
```

### Rules
- Summary line: imperative mood, max 72 characters, no period at end
- Body: explain WHY, not what (the diff shows what)
- Reference issues: `Closes #123`, `Fixes #456`, `Part of #789`
- No `WIP`, `stuff`, `asdf`, or similar lazy messages in final commits

## Pull Request Process

### Before Opening a PR
- [ ] Branch is up to date with base branch
- [ ] All tests pass locally
- [ ] Self-reviewed the diff
- [ ] No debug code, `console.log`, or commented-out code

### PR Description Template
```markdown
## What
[One paragraph describing what this PR does]

## Why
[Why this change is needed — link to issue/ticket]

## How
[Key implementation decisions worth highlighting]

## Testing
[How you verified it works — test steps, screenshots, etc.]

## Checklist
- [ ] Tests added/updated
- [ ] Docs updated (if API changed)
- [ ] No breaking changes (or breaking changes documented)
```

### Review Process
- At least 1 approval required (teams: 2 for main, 1 for hotfix)
- Address all comments before merging — or explicitly resolve with justification
- Prefer squash merge for features; merge commit for releases; rebase for small fixes
- Delete branch after merge

## Tagging and Releases
- Semantic versioning: `MAJOR.MINOR.PATCH`
- Tag format: `v1.2.3`
- Changelog updated with every release
- Release branch cut from `develop` → merged to `main` + `develop`

## Hotfix Protocol
1. Branch from `main`: `hotfix/description`
2. Fix + test
3. PR directly to `main` (1 reviewer minimum)
4. After merge: tag release and backport to `develop`

## What NOT to Commit
- Secrets, API keys, passwords — use `.env` files (gitignored)
- Generated files: `node_modules/`, `__pycache__/`, `dist/`, `*.pyc`
- Large binary files (use Git LFS if needed)
- Editor config files (unless team-wide: `.editorconfig` ok, `.vscode/settings.json` no)
- OS files: `.DS_Store`, `Thumbs.db`
