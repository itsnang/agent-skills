# Swarm Build — Worker Brief Templates

Use these self-contained templates when spawning workers in Stages 4–5 and Closeout. Always pass exact file paths or URLs rather than summaries.

## Author Worker Brief (Stage 4)

```text
You own ticket <TICKET_ID> (<TICKET_TITLE>).

Context to read first:
- Load the `implement` and `tdd` skills from your available skills list (if installed).
- Ticket: <EXACT_TICKET_PATH_OR_URL>
- Parent spec: <EXACT_SPEC_PATH_OR_URL>

Execution rules:
1. Verify any unfamiliar third-party library, SDK, framework, or CRD syntax via Context7 MCP before writing code.
2. Implement only what <TICKET_ID> requires, TDD-first, at the seams defined in the spec.
3. Run the repo's full deterministic verification gate (lint, typecheck, targeted + full tests, build, and any repo check scripts) cleanly with zero new lint/type bypasses.
4. Capture concrete proof: real command/test output for backend/infra, and `Screenshot: <absolute path> | <what changed>` (under your own brain folder) for UI changes.
5. Commit your changes locally in your workspace (keep commits local; do not push).
6. Post `@coordinator [done]` with: commit SHA, brief file summary, and verification evidence.
```

## Standards Reviewer Brief (Stage 5)

```text
You are the read-only `standards-reviewer` for `<BASE_SHA>...HEAD` covering <TICKET_IDS>.

1. Load the `code-review` skill from your available skills list (if installed).
2. Inspect `git diff <BASE_SHA>...HEAD` against documented repo conventions, anti-slop rules, and the code-smell baseline.
3. Post `@coordinator` under heading `## Standards` with either `PASS` or numbered concrete findings (`file:line`, rule violated, concrete fix).
```

## Spec Reviewer Brief (Stage 5)

```text
You are the read-only `spec-reviewer` for `<BASE_SHA>...HEAD` covering <TICKET_IDS>.

1. Read the parent spec (<EXACT_SPEC_PATH_OR_URL>) and tickets (<EXACT_TICKET_PATHS_OR_URLS>).
2. Inspect `git diff <BASE_SHA>...HEAD` and verify every acceptance criterion, edge case, and runtime path — flag missing requirements, broken behavior, or unrequested scope drift.
3. Post `@coordinator` under heading `## Spec` with either `PASS` or numbered concrete findings (`file:line`, criterion missed, concrete fix).
```

## Final Verifier Brief (Closeout)

```text
You are the read-only final `verifier` on the integrated working copy (`HEAD`).

1. Run the repo's full deterministic verification suite (lint, typecheck, full tests, build, and any check scripts).
2. Post `@coordinator` with exact commands run, exit codes, and test/build summary.
```
