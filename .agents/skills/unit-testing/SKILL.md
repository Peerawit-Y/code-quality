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
2. **Coverage & Test Mapping**: Identify untracked or untested modules by checking existing test directory mapping.
3. **Framework Identification**: Determine existing test runners and coverage reporters (`pytest`, `jest`, `vitest`, `go test`).

### Phase 2: Systematic Project-Wide Test Generation
1. **Module Priority Layering**: Group project files by dependency layer (Core Utilities -> Services -> API Routes -> UI).
2. **Batch Generation**: Generate tests module-by-module across the entire codebase.
3. **Mocking & Isolation**: Ensure zero real external network or database calls.

### Phase 3: Suite Execution & Coverage Audit Report
1. Execute full project test suite in sandboxed execution mode.
2. Provide a clean summary table of test results and coverage percentage.
3. Fix root causes for any failing tests until 100% test pass rate is achieved.

---

## Mode 2: Targeted Module & Function Testing (`/test`)

Follow the **Arrange-Act-Assert (AAA)** pattern to test specific functions and edge cases.
