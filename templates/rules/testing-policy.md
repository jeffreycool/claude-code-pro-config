# Testing Policy

## Philosophy
Tests are first-class code. A bug fixed without a test is a bug scheduled to return.

## Test Pyramid

```
        /\
       /  \   E2E Tests (few, slow, high confidence)
      /----\
     /      \ Integration Tests (moderate, test boundaries)
    /--------\
   /          \ Unit Tests (many, fast, precise)
  /____________\
```

- **Unit**: Individual functions, classes, pure logic
- **Integration**: API endpoints, database queries, service interactions
- **E2E**: Critical user flows (checkout, login, core workflow)

## Coverage Targets
| Layer | Minimum | Goal |
|-------|---------|------|
| Business logic | 80% | 90%+ |
| API endpoints | 70% | 85%+ |
| UI components | 50% | 70%+ |
| E2E critical paths | 100% of P0 flows | — |

These are guidelines, not absolutes — untested legacy code doesn't fail CI, new code does.

## Unit Test Rules
- Test behavior, not implementation — tests should not break when internals change
- One logical assertion per test (multiple `expect` calls for one scenario is fine)
- Test names describe the scenario: `it('returns 0 when cart is empty')`
- No production database, no network calls, no file system — mock all external deps
- Tests must be deterministic — no `Date.now()`, no random without seeding

### Test Structure (AAA Pattern)
```typescript
describe('calculateDiscount', () => {
  it('applies percentage discount to price', () => {
    // Arrange
    const price = 100;
    const discountPct = 20;

    // Act
    const result = calculateDiscount(price, discountPct);

    // Assert
    expect(result).toBe(80);
  });

  it('throws when discount exceeds 100%', () => {
    expect(() => calculateDiscount(100, 150)).toThrow('Discount must be 0-100');
  });
});
```

## Integration Test Rules
- Use a real test database (separate from dev/prod)
- Reset state between tests — use transactions that rollback, or truncate tables
- Test the happy path AND key error paths (not found, unauthorized, invalid input)
- Verify response shape, not just status code

## Test Data
- Use factories / builders for test data, not literal objects scattered in tests
- Never test against production data
- Seed files for integration tests checked into repo
- Faker libraries for realistic but fake data

## CI/CD Requirements
- All tests run on every PR
- PRs cannot merge if tests fail — no exceptions
- Tests must complete in < 5 minutes (unit + integration); E2E in < 15 min
- Flaky tests are P2 issues — fix or delete within one sprint

## What NOT to Test
- Framework internals (don't test that React renders, test that YOUR component renders correctly)
- Trivial getters/setters with no logic
- Implementation details that change without behavior changing
- Third-party library behavior

## Testing Anti-Patterns to Avoid
- **Snapshot tests for logic**: Snapshots test UI shape, not correctness
- **Testing mocks**: Verifying a mock was called is not testing behavior
- **Brittle selectors**: `div > ul > li:first-child` — use semantic selectors or `data-testid`
- **Sleeping in tests**: `setTimeout(done, 1000)` — use `waitFor` or proper async patterns
- **Giant test files**: Split by feature, not by type

## Regression Test Rule
When fixing a bug:
1. Write a failing test that reproduces the bug
2. Fix the bug
3. Verify the test passes
4. The test stays in the suite forever
