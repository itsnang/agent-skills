---
name: swarm-build
description: "Run the 5-stage native-swarm build pipeline: grill/wayfinder -> spec -> tickets -> parallel TDD -> two-axis review."
disable-model-invocation: true
---

# Swarm Build Pipeline

Drive a feature or refactor from open questions to verified code across five stages:

`[1] Discover & Decide` -> `[2] Synthesize Spec` -> `[3] Slice Tickets` -> `[4] Parallel TDD Swarm` -> `[5] Two-Axis Review`

This skill authorizes calling `swarm`, `post_message`, `read_board`, and `swarm_wait`. Before spawning the first worker, load the built-in `native_swarm` and `swarm_pane` skills from your available skills list.

Once workers are active, act strictly as coordinator: delegate investigation, coding, verification, and review to workers.

## Standing Rules

- **Verify external APIs live**: Check unfamiliar library, framework, SDK, or CRD syntax and defaults via Context7 MCP (`resolve-library-id` -> `query-docs`, or the `context7-mcp` skill) before locking a spec or writing code.
- **Deterministic gate before review**: Every author passes the repo's full verification suite (lint, typecheck, unit/integration tests, build, and any repo check script) cleanly with zero new lint or type bypasses before waking reviewers.
- **Proof over diffs**: Every completed ticket includes concrete evidence — real command/test output for backend or infra changes, and a `Screenshot: <absolute path> | <what changed>` line (saved in the worker's own brain directory per `swarm_pane`) for UI changes.
- **Portable skill loading**: Resolve companion skills (`grilling`, `domain-modeling`, `wayfinder`, `to-spec`, `to-tickets`, `implement`, `tdd`, `code-review`) by name from your available skills list (or `~/.gemini/config/skills/<name>/SKILL.md`). If a companion skill is absent on the current machine, execute the stage using the completion criteria below.

## Entry Router

Detect the entry stage from the user's request and workspace state, announce it in one line, and start there:

- **Published tickets exist** (tracker issues or `.scratch/<slug>/issues/`, skipping `done`): start at **Stage 4**.
- **Published spec exists** (spec URL/ID or `.scratch/<slug>/spec.md`): start at **Stage 3**.
- **Decisions settled in conversation**, no spec yet: start at **Stage 2**.
- **Large, multi-session initiative** or existing `wayfinder:map`: start at **Stage 1b**.
- **Fresh feature, refactor, or design idea**: start at **Stage 1a**.

## Stage 1 — Discover & Decide (HITL)

Keep the human interview with the coordinator so every product decision stays with the user. Dispatch read-only `researcher` workers in parallel whenever a frontier question needs codebase or live-docs evidence.

- **Stage 1a (Focused discovery)**: Load `grilling` and `domain-modeling`. Interview in tight rounds across open decisions; update `GLOSSARY.md` and `docs/adr/` as decisions lock.
- **Stage 1b (Large initiative)**: Load `wayfinder`. Map the decision frontier or resolve the next decision node; dispatch parallel read-only workers for `wayfinder:research` items.

**Done when:** Every open decision on the frontier is explicitly confirmed by the user.

## Stage 2 — Synthesize Spec (HITL Seam Gate)

Load `to-spec`.

1. Propose the highest testable module seams and confirm them with the user before drafting the spec.
2. Write and publish the spec to the configured tracker (or `.scratch/<slug>/spec.md` locally).

**Done when:** Seams are user-approved and the spec has a concrete URL, ID, or file path.

## Stage 3 — Slice Into Tickets (HITL DAG Gate)

Load `to-tickets`.

1. Break the spec into vertical *tracer-bullet* tickets with explicit `Blocked by` edges (use expand-contract batches only for cross-cutting refactors).
2. Present the numbered DAG and blocking edges to the user and refine until approved.
3. Publish every approved ticket with initial status `ready-for-agent`.

**Done when:** User approves the breakdown and every ticket exists with explicit `Blocked by` edges and verifiable acceptance criteria.

## Stage 4 — Parallel Swarm Implementation (Frontier Loop)

**Quota Guard:** Count remaining tickets that can genuinely run concurrently in the DAG. If fewer than 2 tickets are parallelizable (a single ticket or a strictly linear chain), execute Stages 4–5 sequentially in single-agent mode (loading `implement`, `tdd`, and `code-review`) to conserve quota.

When 2 or more tickets can run in parallel, initialize the swarm if inactive:

1. Call `swarm{action:"title", title:"<short goal>"}`.
2. Add `monitor` when `swarm_monitor` is available (`"You are this swarm's stall monitor. Load the swarm_monitor skill and follow it. Post only to break a stall."`).
3. Write `<appData>/brain/<conversation-id>/.system_generated/swarm/plan.json` grouped by outcome threads, updating it as workers or threads change.
4. Put the `open_board` link on its own line in your update to the user.

For worker brief templates across Stages 4–5 and Closeout, read [references/worker-briefs.md](./references/worker-briefs.md).

For each wave of **unblocked frontier tickets** (every non-`done` ticket whose `Blocked by` dependencies are `done`):

1. Mark each claimed ticket `in-progress` in its ticket file or tracker.
2. Spawn one author worker per unblocked ticket (e.g., `t01-auth-guard`).
3. Use `workspace: "share"` for concurrent authors so edits and builds stay isolated; keep read-only reviewers and a sole author on `workspace: "inherit"`.
4. Send a self-contained brief (exact ticket path/URL, parent spec path/URL, Context7 check, TDD-first at agreed seams, full deterministic gate, commit locally without pushing, report `@coordinator [done]` with SHA + proof).
5. Integrate each finished author's commit(s) cleanly into the main working copy before killing its shared workspace.

**Done when:** Every ticket in the wave is cleanly integrated into the main working copy with a green deterministic gate.

## Stage 5 — Two-Axis Swarm Code Review

After integrating a ticket or wave, capture the exact diff range (`<base-sha>...HEAD`) and dispatch both fresh read-only reviewers in parallel (`workspace: "inherit"`), loading `code-review`:

- **`standards-reviewer`**: Audits the diff against repo standards, anti-slop checks, and the code-smell baseline.
- **`spec-reviewer`**: Audits the diff against the spec and ticket acceptance criteria for missing behavior, regressions, or scope drift.

Keep both review axes separate in reports and routing.

- **If violations or spec defects appear:** Route the exact board post numbers (`#N`, `#M`) back to the responsible author (or spawn a fresh fixer) to patch, re-pass the deterministic gate, and get sign-off from the flagging reviewer.
- **Once both axes pass:** Immediately checkpoint the ticket status to `done` in its file/tracker so any paused session resumes cleanly, retire finished authors (keep `monitor`), and dispatch newly unblocked frontier tickets back into **Stage 4**.

## Closeout

Once every ticket in the DAG is marked `done`:

1. Dispatch one final read-only `verifier` worker on the integrated working copy to run the full deterministic gate end to end.
2. Post one line `[done] <summary>` with zero `@` mentions so `monitor` goes quiet.
3. Kill finished workers (leave `monitor` alone).
4. Present a concise summary to the user: landed tickets, separate `## Standards` and `## Spec` review outcomes, and final verification output. Keep commits local until the user asks to push, and end with `open_board` on its own line.
