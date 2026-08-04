---
name: security-audit
description: "Performs security audits, static code analysis (SAST), hardcoded secret detection, dependency vulnerability checks, and OWASP Top 10 reviews. Use when asked to audit codebase security or when using /audit, /security, or /security-audit."
---

# Universal Security Audit Skill

This skill defines a comprehensive, multi-language security auditing process to identify vulnerabilities, secret leaks, and insecure code practices across projects.

---

## Security Audit Workflow

### Phase 1: Hardcoded Secret & Credential Scanning
Inspect codebase and config files for hardcoded API Keys, Passwords, Private Keys, or Database credentials.

### Phase 2: Dependency Vulnerability Check
Check dependencies for known CVE vulnerabilities using package manager tools (`npm audit`, `pip audit`, `govulncheck`).

### Phase 3: OWASP Top 10 Code Review
Scan source code for injection vulnerabilities (SQLi, Command Injection), XSS, Path Traversal, SSRF, and Broken Access Control.

### Phase 4: Remediation Report & Safe Patching
Provide a severity table (Critical / High / Medium / Low) with clear, non-breaking remediation code patches.
