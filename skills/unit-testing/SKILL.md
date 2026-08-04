---
name: unit-testing
description: "Guides unit test generation, execution, project-wide coverage checking, and debugging across major programming languages (Python, TypeScript/JavaScript, Go, Java). Use when asked to write tests, test the whole project, fix broken tests, or when using /test, /test-all, /test-project, or /unit-testing."
---

# Universal Unit Testing & Project-Wide Coverage Skill

This skill provides step-by-step instructions and best practices for creating, executing, repairing, and generating unit test suites for single functions or entire project codebases.

> [!IMPORTANT]
> **Core Principle**: Never swallow test failures, comment out assertions, or delete failing tests to pass a build. Always resolve the root cause in the underlying application code or update out-of-date test expectations.

---

## Mode 1: Project-Wide Testing Workflow (`/test-all`, `/test-project`)

When tasked with generating or running unit tests for the **entire project**:

### Phase 1: Project Architecture & Untested Code Discovery
1. **Source Code Inventory**: Scan project directory structure to discover all source files (`.py`, `.ts`, `.js`, `.go`, `.java`).
2. **Coverage & Test Mapping**: Identify untracked or untested modules by checking existing test directory mapping (e.g. matching `src/utils/math.ts` with `tests/utils/math.spec.ts`).
3. **Framework Identification**: Determine existing test runners and coverage reporters:
   - **Python**: `pytest --cov=. --cov-report=term-missing`
   - **TypeScript / JavaScript**: `jest --coverage` or `vitest run --coverage`
   - **Go**: `go test -v -cover ./...`
   - **Java**: `mvn test` or `./gradlew test` (JaCoCo)

### Phase 2: Systematic Project-Wide Test Generation
1. **Module Priority Layering**: Group project files by dependency layer (e.g. Core Utilities -> Services -> API Routes / Handlers -> UI Components).
2. **Batch Generation**: Generate tests module-by-module across the entire codebase to prevent missing edge cases.
3. **Mocking & Isolation**: Ensure zero real external network or database calls during full suite runs.

### Phase 3: Suite Execution & Coverage Audit Report
1. Execute full project test suite in sandboxed execution mode.
2. Provide a clean summary table of test results and coverage percentage per module.
3. Fix root causes for any failing tests until 100% test pass rate is achieved.

---

## Mode 2: Targeted Module & Function Testing (`/test`)

Follow the **Arrange-Act-Assert (AAA)** pattern:

1. **Arrange**: Set up pre-conditions, input data, and mock external boundaries (network calls, DB queries, file system access).
2. **Act**: Execute the specific function or method under test.
3. **Assert**: Verify actual return value or state change against expected outcomes.

### Test Design Guidelines:
- **Test Isolation**: Each test must run independently without reliance on execution order.
- **Edge Cases & Boundaries**:
  - `null` / `undefined` / `None` handling
  - Empty strings, empty collections, and zero values
  - Exception triggering conditions (e.g. invalid arguments, missing keys)
  - Boundary values (e.g. `min`, `max`, `overflow`)

---

## Language-Specific Execution Commands

- **Python**: `pytest` / `pytest --cov=.`
- **TypeScript / JavaScript**: `npm test` / `jest --coverage` / `vitest --coverage`
- **Go**: `go test -v -cover ./...`
- **Java**: `mvn test` / `./gradlew test`
