# AGENTS.md — edit.it

## Project

edit.it builds a **video-editing skill** that drives **Blender MCP** as its render/animation and editing engine (not three.js) — including Blender's scriptable VSE (Video Sequence Editor) for footage editing.

**Audiences (in order):**
1. **Vlog makers** — raw footage in → auto-edited video out.
2. **Product owners** — product in → explainer or launch video out.
3. **Video editors** — AI assistant that accelerates real editing work.

**Flagship flows:**
- **Flow A — raw footage auto-edit:** user hands raw footage + "watch it frame by frame and edit it." Skill analyzes footage, then automatically: hooks, cuts/pacing, b-roll selection, color correction, poppy sound effects/SFX, music. Outputs BOTH shortform (9:16) and longform (16:9) from one pass.
- **Flow B — product video:** user describes a product → skill produces explainer or launch video (scenes built in Blender, rendered, sound designed).

End state: a skill that takes a video task, decomposes it, executes via subagents, and delivers verified video files.

## RULE 1 — Decompose every task, execute with subagents (non-negotiable)

Every task you receive, always:

1. Break it into small steps/chunks first. One chunk = one clear deliverable, ideally ≤2 files.
2. Dispatch chunks to subagents. Run independent chunks in parallel.
3. Main thread only plans, dispatches, verifies results, integrates, commits. Main thread never implements multi-step work inline.
4. Exception: trivial single-line typo fixes may run inline.

Subagent routing:

| Chunk type | Subagent |
|---|---|
| Locate code, map dirs, read-only research | `explore`, `cavecrew-investigator` |
| Multi-file feature, research + implement | `general` |
| Surgical 1–2 file edit | `cavecrew-builder` |
| Diff/file review after a chunk lands | `cavecrew-reviewer` |

Track every multi-step task in claude-mem work state (`work_state_write`, one list per task, statuses todo/doing/done/dropped).

## Skill loading

Load skills with the `skill` tool on demand — never load everything up front.

| Situation | Skill |
|---|---|
| Start of any task | `using-superpowers` |
| New feature, creative work, before planning | `brainstorming` |
| Multi-step work needs a plan | `writing-plans`, `planning-and-task-breakdown` |
| Executing a plan | `executing-plans`, `subagent-driven-development`, `incremental-implementation` |
| Parallel independent chunks | `dispatching-parallel-agents` |
| Creating or editing a skill | `writing-skills` (TDD iron law applies) |
| User says "be delusional" / wants 10x | `be-delusional` |
| Review a diff or change | `ponytail-review`, `code-review` |
| Claiming work complete | `verification-before-completion` |
| Something broken | `systematic-debugging`, `diagnosing-bugs` |
| Git commit / branch / PR | `git-workflow-and-versioning`, `caveman-commit` |

Project-local skills live in `.opencode/skills/<skill-id>/SKILL.md`. Global skills live in `~/.config/opencode/skills`.

## Standard practices

- **Skills are code.** Test-first per `writing-skills`: no skill ships without a failing baseline test. No batch-created untested skills.
- **Verify before claiming done.** Run the command, show the output. Evidence before assertions.
- **Small conventional commits.** One chunk of work per commit where possible.
- **Decisions go in writing.** Architecture choices land in MEMORY.md, not just chat.
- **Reference videos are learning material.** When a task says "make it like X", study `reference/` first.

## Memory

Update `MEMORY.md` at the end of every work session: decisions made, progress, open tasks. Newest entries on top of each section.
