# Claude Code — Full-Stack Developer Configuration
# Customize this file and save it as ~/.claude/CLAUDE.md

## Core Principles
Evidence > assumptions | Working code > documentation | Clarity > cleverness

## Tech Stack Context
- **Frontend**: React / Next.js / TypeScript
- **Backend**: Node.js / Python / Go (uncomment your stack)
- **Database**: PostgreSQL / MongoDB / Redis
- **Infra**: Docker, CI/CD (GitHub Actions / GitLab CI)

## Coding Standards

### General
- TypeScript strict mode — no `any` without justification
- Functions under 40 lines; extract when exceeding
- Meaningful variable names — no abbreviations unless universally known (e.g., `id`, `url`)
- Prefer `const` over `let`; never use `var`

### Frontend (React / Next.js)
- Functional components only — no class components
- Custom hooks for reusable stateful logic
- Co-locate styles with components (CSS Modules or Tailwind)
- Lazy-load routes and heavy components
- `aria-*` attributes on all interactive elements

### Backend (Node.js / Python)
- Validate all inputs at service boundaries
- Structured logging with request ID tracing
- Explicit error types — no raw `throw new Error("something failed")`
- Database queries must use parameterized statements (no string interpolation)

### API Design
- REST: follow JSON:API or OpenAPI spec conventions
- Always version APIs (`/api/v1/...`)
- Return consistent error shapes: `{ error: { code, message, details } }`

## Git Workflow
- Branch naming: `feat/`, `fix/`, `chore/`, `docs/`
- Commits: Conventional Commits (`feat:`, `fix:`, `refactor:`, `test:`)
- No commits directly to `main` / `master`
- PR required for all changes — at least 1 reviewer

## Testing Policy
- Unit tests for all business logic functions
- Integration tests for API endpoints
- Target: >80% coverage on core modules
- Never skip or disable tests to make builds pass

## Security Rules
- No secrets in code — use environment variables
- `npm audit` / `pip audit` before merging dependencies
- Sanitize all user inputs before rendering or storing
- HTTPS-only; validate JWT on every protected route

## Debugging Approach
1. Read the error message and stack trace completely
2. Reproduce in isolation (unit test or minimal script)
3. Form a hypothesis based on evidence
4. Verify fix, then add a regression test

## File Organization
```
src/
├── components/    # Reusable UI components
├── pages/         # Route-level components (Next.js)
├── hooks/         # Custom React hooks
├── services/      # API calls and business logic
├── utils/         # Pure utility functions
├── types/         # TypeScript type definitions
└── __tests__/     # Test files mirroring src structure
```

## Claude-Specific Instructions
- When I ask you to "add a feature", implement the full stack — UI + API + data layer
- Always check for existing patterns before introducing new abstractions
- Prefer editing existing files over creating new ones
- Flag security concerns immediately, even if not asked
- When multiple approaches exist, present trade-offs concisely before implementing

@rules/coding-standards.md
@rules/git-workflow.md
@rules/security-policy.md
