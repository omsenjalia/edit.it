# Workflow — task decomposition and subagent execution

Applies to every task. Mirrors AGENTS.md Rule 1; this file holds the operational detail.

## The loop

```
1. CLARIFY   — restate the task, confirm scope, name the deliverable
2. DECOMPOSE — list chunks; each chunk = one deliverable, ideally ≤2 files
3. SEQUENCE  — mark dependencies; independent chunks run in parallel
4. DISPATCH  — one subagent per chunk with a self-contained prompt
5. VERIFY    — check each chunk's output against its acceptance criteria
6. INTEGRATE — assemble, run whole, review diff (cavecrew-reviewer)
7. COMMIT    — small conventional commits; update MEMORY.md if session ends
```

## Dispatch prompt template

Every subagent prompt must be self-contained:

```
Task: <one chunk, one deliverable>
Context: <paths, constraints, relevant AGENTS.md rules>
Acceptance: <observable pass/fail>
Out of scope: <everything else — explicitly>
```

## Parallelism rules

- Chunks touching the same file never run in parallel.
- Read-only research (`explore`, `cavecrew-investigator`) always parallel-safe.
- After parallel batch: verify all results before the next batch.

## When NOT to dispatch

- Single-line typo fix → inline (or `cavecrew-builder` if you want a receipt).
- Anything else → subagents. No exceptions for "it's quick".

## Anti-patterns

- Main thread implementing a multi-step chunk directly.
- Vague subagent prompts missing acceptance criteria.
- Claiming done without running verification.
- Two subagents editing the same file concurrently.
