# Coding Standards

Rule priority: Correctness > Readability > Performance

## Universal Rules (all languages)

### Naming
- Variables and functions: descriptive, intention-revealing names
- No single-letter variables except loop indices (`i`, `j`) and math (`x`, `y`)
- Boolean names: start with `is`, `has`, `can`, `should` (e.g., `isLoading`, `hasPermission`)
- Constants: SCREAMING_SNAKE_CASE (Python, JS/TS) or PascalCase (Go)

### Functions
- Single responsibility — one function does one thing
- Max ~40 lines; extract when exceeding (use judgment)
- Max 3-4 parameters; use an object/struct if more are needed
- Return early to reduce nesting — fail fast, succeed at the end

### Comments
- Comment WHY, not WHAT — the code shows what, comments explain why
- No commented-out code in PRs — delete it, git history has it
- TODO comments must include owner and issue reference: `// TODO(alice): fix after #123`

### Error Handling
- Never silently swallow errors
- Log errors with context (what was being attempted, what failed)
- Use specific error types, not generic messages
- Surface errors at the right abstraction level

## TypeScript / JavaScript
```
// ✅ Good
const isAuthenticated = (user: User): boolean => !!user.token;

// ❌ Bad
const check = (u: any) => u.token ? true : false;
```
- `strict: true` in tsconfig — no exceptions without documented reason
- `interface` for object shapes; `type` for unions and aliases
- No `any` — use `unknown` and narrow properly
- Async/await over raw Promises; always handle rejections
- `const` by default; `let` only when reassignment is needed; never `var`

## Python
```python
# ✅ Good
def calculate_discount(price: float, discount_pct: float) -> float:
    """Return price after applying percentage discount."""
    if not 0 <= discount_pct <= 100:
        raise ValueError(f"Discount must be 0-100, got {discount_pct}")
    return price * (1 - discount_pct / 100)

# ❌ Bad
def calc(p, d):
    return p - (p * d / 100)
```
- Type hints on all function signatures
- Docstrings on all public functions and classes
- `black` + `isort` for formatting (run before commit)
- `ruff` or `pylint` for linting
- Avoid mutable default arguments: `def f(items=None): items = items or []`

## Go
- `gofmt` — non-negotiable, runs in CI
- Error handling: always check and handle errors explicitly
- Prefer returning errors over panicking
- Table-driven tests with `t.Run()`
- Context as first parameter on functions that do I/O

## SQL
- All queries use parameterized statements — no string concatenation
- Explicit column names in SELECT — no `SELECT *` in production code
- Add indexes for columns used in WHERE clauses and JOINs
- Wrap multi-statement operations in transactions
- Column aliases in complex queries for clarity

## Implementation Completeness
- No TODO, FIXME, HACK comments in merged code — finish it or track in backlog
- No placeholder/stub implementations that silently do nothing
- Started features must reach working state before merge
