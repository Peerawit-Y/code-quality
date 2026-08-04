---
name: unit-testing
description: "Guides unit test generation, execution, coverage checking, and debugging across major programming languages (Python, TypeScript/JavaScript, Go, Java). Use when asked to write tests, fix broken tests, or when using /test or /unit-testing."
---

# Universal Unit Testing Skill

This skill provides step-by-step instructions and best practices for creating, executing, and repairing unit tests in multi-language environments.

> [!IMPORTANT]
> **Core Principle**: Never swallow test failures, comment out assertions, or delete failing tests to pass a build. Always resolve the root cause in the underlying application code or update out-of-date test expectations.

---

## Workflow & Execution Phases

### Phase 1: Framework & Convention Discovery
Before writing or running tests:
1. Inspect the codebase for existing test files (e.g. `tests/`, `__tests__/`, `*_test.go`, `*.spec.ts`).
2. Identify the testing framework and runner used in the project:
   - **Python**: `pytest`, `unittest`
   - **JavaScript / TypeScript**: `Jest`, `Vitest`, `Mocha`
   - **Go**: `testing` package (`go test`)
   - **Java**: `JUnit 5`, `TestNG`
3. Check configuration files (`pytest.ini`, `jest.config.js`, `package.json`, `go.mod`, `pom.xml`) for setup flags, coverage requirements, and mock configurations.

---

### Phase 2: Writing High-Quality Unit Tests
Follow the **Arrange-Act-Assert (AAA)** pattern:

1. **Arrange**: Set up pre-conditions, input data, and mock external boundaries (network calls, DB queries, file system access).
2. **Act**: Execute the specific function or method under test.
3. **Assert**: Verify the actual return value or state change against expected outcomes.

#### Test Design Guidelines:
- **Test Isolation**: Each test must run independently without reliance on execution order or shared mutable global state.
- **Edge Cases & Boundaries**:
  - `null` / `undefined` / `None` handling
  - Empty strings, empty collections, and zero values
  - Exception triggering conditions (e.g. invalid arguments, missing keys)
  - Boundary values (e.g. `min`, `max`, `overflow`)
- **Mocking External Dependencies**:
  - Never allow unit tests to trigger real network requests, production DB updates, or external API calls.
  - Use appropriate language mocking tools (`unittest.mock`, `jest.fn()`, `gomock`, `Mockito`).

---

### Phase 3: Language-Specific Patterns

#### 1. Python (`pytest`)
- Use `pytest.fixture` for reusable test context.
- Use `@pytest.mark.parametrize` for data-driven testing.
- Catch expected exceptions with `with pytest.raises(ExpectedException):`.

#### 2. TypeScript / JavaScript (`Jest` / `Vitest`)
- Use `describe` blocks to organize logically grouped unit specs.
- Use `jest.spyOn()` or `vi.spyOn()` for spying and mocking methods.
- Handle async promises correctly using `async / await` or `.resolves` / `.rejects`.

#### 3. Go (`testing`)
- Use Table-Driven Tests pattern (`struct` slices with input & expected values).
- Use `t.Run(name, func(t *testing.T) {...})` for subtests.
- Use `t.Fatalf` for fatal test setup failures and `t.Errorf` for assertion checks.

---

### Phase 4: Execution & Verification
1. Execute test suite in sandboxed terminal mode.
2. Read full error tracebacks for any failing tests before making edits.
3. Ensure 100% clean test execution post-fix.
