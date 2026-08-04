---
name: security-audit
description: "Performs security audits, static code analysis (SAST), hardcoded secret detection, dependency vulnerability checks, and OWASP Top 10 reviews. Use when asked to audit codebase security or when using /audit, /security, or /security-audit."
---

# Universal Security Audit Skill

This skill defines a comprehensive, multi-language security auditing process to identify vulnerabilities, secret leaks, and insecure code practices across projects.

> [!CAUTION]
> **Safety First**: Never output actual production secrets, passwords, or private keys to logs or artifacts. Mask sensitive data immediately (e.g. `AKIA****************`).

---

## Security Audit Workflow

### Phase 1: Hardcoded Secret & Credential Scanning
Inspect codebase and config files for hardcoded credentials:
- **API Keys & Tokens**: AWS Access Keys (`AKIA...`), GCP API Keys (`AIza...`), GitHub Personal Access Tokens (`ghp_...`), JWTs.
- **Private Keys**: RSA / SSH Private Keys (`-----BEGIN PRIVATE KEY-----`).
- **Database Credentials**: Connection strings containing usernames and passwords (`postgres://user:pass@host`).
- **Configuration Files**: `.env`, `config.json`, `settings.py`, `application.yml`, Dockerfiles, K8s manifests.

> [!TIP]
> Recommend moving hardcoded secrets to Environment Variables, Secret Manager (GCP/AWS), or `.env` files added to `.gitignore`.

---

### Phase 2: Dependency & Supply Chain Vulnerability Check
Check dependencies for known CVE vulnerabilities using package manager tools:
- **Node.js / NPM**: `npm audit` or `yarn audit`
- **Python**: `pip audit` or `safety check`
- **Go**: `govulncheck ./...`
- **General / Container**: Inspect lockfiles (`package-lock.json`, `Pipfile.lock`, `go.sum`) for outdated/vulnerable packages.

---

### Phase 3: OWASP Top 10 Code Review
Scan source code for common vulnerability patterns:

1. **Injection Vulnerabilities (SQLi, Command Injection)**
   - Unsanitized string formatting in database queries (`f"SELECT * FROM users WHERE id = {user_input}"`).
   - Dynamic command execution with user input (`os.system(...)`, `exec(...)`, `child_process.exec(...)`).
2. **Broken Access Control & Authentication**
   - Missing authorization checks on endpoint routes.
   - Weak password hashing (e.g. MD5 or SHA1 instead of bcrypt/Argon2).
3. **Cross-Site Scripting (XSS)**
   - Unescaped user input rendered in DOM (`dangerouslySetInnerHTML`, `innerHTML`, `v-html`).
4. **Server-Side Request Forgery (SSRF)**
   - Passing unvalidated user-controlled URLs directly to HTTP fetching functions (`fetch(req.body.url)`).
5. **Path Traversal**
   - Unvalidated file path concatenation allowing access outside workspace (`fs.readFile('/path/' + user_input)`).
6. **Insecure Deserialization**
   - Unsafe YAML/Pickle loading (`pickle.loads(...)`, `yaml.unsafe_load(...)`).

---

### Phase 4: Remediation Report & Safe Patching
When reporting findings, provide structured output:

| Severity | Category | File & Location | Risk Description | Recommended Fix |
| :--- | :--- | :--- | :--- | :--- |
| `CRITICAL` / `HIGH` / `MEDIUM` / `LOW` | OWASP / Secret / CVE | `[path/to/file](file:///path)` | Summary of exposure | Secure code replacement |

- Provide safe code patches that fix vulnerabilities without breaking functionality.
- Verify fixes with test suites where applicable.
