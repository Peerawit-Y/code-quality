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
2. Identify the testing framework used (pytest, Jest, Vitest, go test, JUnit).
3. Check configuration files for setup flags and coverage rules.

### Phase 2: Writing High-Quality Unit Tests
Follow the **Arrange-Act-Assert (AAA)** pattern:
- **Arrange**: Set up pre-conditions and mock external boundaries.
- **Act**: Execute the specific function under test.
- **Assert**: Verify outcomes and boundary/edge conditions.

### Phase 3: Execution & Verification
- Execute test suite in sandboxed terminal mode.
- Fix root causes without suppressing error logs.
