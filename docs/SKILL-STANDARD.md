# Skill standard — how skills are written here

Source of truth: the `writing-skills` skill (load it before authoring anything).

## Layout

```
.opencode/skills/
└── <skill-id>/
    ├── SKILL.md          # required — ID = directory name
    ├── references/       # heavy reference (100+ lines) only
    └── scripts/          # reusable tools only
```

- `skill-id`: lowercase kebab-case, matches directory, `^[a-z0-9]+(-[a-z0-9]+)*$`, ≤64 chars.
- Frontmatter: `name` (display) + `description` (max 1024 chars).
- `description` starts with "Use when..." — triggers and symptoms only, never a workflow summary (a summary makes agents follow the summary instead of reading the skill).

## Iron law

```
NO SKILL WITHOUT A FAILING TEST FIRST
```

Applies to new skills AND edits:

1. **RED** — run a pressure scenario with a subagent WITHOUT the skill. Record the failure/rationalizations verbatim.
2. **GREEN** — write the minimal skill addressing exactly those failures. Re-run: agent now complies.
3. **REFACTOR** — new rationalization found? Add explicit counter, re-test.

Batch-creating skills without testing each one is forbidden.

## Form matches the failure

| Baseline failure | Right form |
|---|---|
| Skips rule under pressure | Prohibition + rationalization table + red flags |
| Output has wrong shape | Positive recipe/contract stating what output IS |
| Missing required element | Structural: REQUIRED field in template |
| Behavior should be conditional | Conditional keyed to observable predicate |

No nuance clauses ("don't X unless...") — they reopen negotiation.

## Quality bar before deploy

- [ ] Failing baseline recorded before writing
- [ ] Compliance verified with skill present
- [ ] One excellent example, not multi-language dilution
- [ ] No narrative storytelling, no generic labels
- [ ] Supporting files only for tools or heavy reference
- [ ] Committed to git
