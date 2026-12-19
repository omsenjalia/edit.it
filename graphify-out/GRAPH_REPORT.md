# Graph Report - edit.it  (2026-12-19)

## Corpus Check
- 60 files · ~174,217 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 5 file(s) not represented in the graph (top: (none) 4, .jsonc 1)

## Summary
- 1347 nodes · 2428 edges · 122 communities (73 shown, 49 thin omitted)
- Extraction: 100% EXTRACTED · 0% INFERRED · 0% AMBIGUOUS · INFERRED: 10 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `eb445877`
- Run `git rev-parse HEAD` and compare to check if the graph is stale.
- Run `graphify update .` after code changes (no API cost).

## Community Hubs (Navigation)
- editit-studio/scripts/fx.py
- cinetic-studio/scripts/fx.py
- editit-studio/scripts/motion.py
- cinetic-studio/scripts/rhythm.py
- cinetic-studio/scripts/review.py
- editit-studio/scripts/review.py
- cinetic-studio/scripts/study.py
- numpy
- editit-studio/scripts/lettering.py
- cinetic-studio/scripts/lettering.py
- editit-studio/scripts/kinetic.py
- numpy
- cinetic-studio/scripts/kinetic.py
- Working commands
- Working commands
- editit-studio/scripts/listen.py
- subprocess
- edit.it — Product Spec (v1)
- cinetic-studio/scripts/stage.py
- cinetic-studio/scripts/sound.py
- Active typography
- Active typography
- editit-studio/scripts/stage.py
- json
- edit.it — Pipeline Operating Manual (P0–P8)
- edit.it — Pipeline Operating Manual (P0–P8)
- Direct a launch
- Ink
- Pose
- Ink
- Pose
- cinetic-studio/scripts/motion.py
- Choose a movement
- mix_audio
- Choose a movement
- Direct a launch
- edit.it — Pipeline Operating Manual (P0–P8)
- mix_audio
- MEMORY.md — persistent project memory
- _parts
- _parts
- Phrase
- editit-studio/scripts/rhythm.py
- Cue
- Phrase
- Cue
- argparse
- _Flex
- _Flex
- SharedText
- shape
- InkFlow
- .read
- SharedText
- InkFlow
- AGENTS.md — edit.it
- Workflow — task decomposition and subagent execution
- Video Edit Blender Skill (`video-edit-blender`)
- Video Edit Blender Skill (`video-edit-blender`)
- Directing from the product
- Visual effects and type
- Cinetic v3
- Directing from the product
- Edit.it Studio (`editit-studio`)
- Skill standard — how skills are written here
- RUNLOG — Case 1 (legacy)
- PixelPass
- pair
- _slice
- _Contact
- RUNLOG — Case 2 (cinetic-v3)
- PixelPass
- Visual effects and type
- _Contact
- RUNLOG — Case 3 (absorbed)
- Testing harness — 3-way vlog edit experiment
- edit.it
- interface
- find_hit
- 5. QA gate spec
- find_hit
- Case 1 — Legacy skill (`video-edit-blender`)
- Case 2 — Pure Cinetic Studio v3 (`cinetic-studio`)
- One place to read
- reveal_mask
- Case 3 — Absorbed skill (`editit-studio`)
- One place to read
- finish
- reveal_mask
- Upstream — Cinetic Studio v3
- handoff
- raster_passes
- handoff
- field
- BRIEF.md
- distribute_footage.sh

## God Nodes (most connected - your core abstractions)
1. `inspect()` - 18 edges
2. `inspect()` - 18 edges
3. `_check()` - 16 edges
4. `_check()` - 16 edges
5. `frame()` - 15 edges
6. `frame()` - 15 edges
7. `Working commands` - 14 edges
8. `Working commands` - 14 edges
9. `_scalar()` - 13 edges
10. `_scalar()` - 13 edges

## Surprising Connections (you probably didn't know these)
- `main()` --calls--> `render()`  [EXTRACTED]
  testing/3-absorbed/.opencode/skills/editit-studio/scripts/fx_preview.py → testing/3-absorbed/.opencode/skills/editit-studio/scripts/stage.py
- `main()` --calls--> `render()`  [EXTRACTED]
  testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/fx_preview.py → testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/stage.py
- `alternates()` --calls--> `check_face()`  [EXTRACTED]
  testing/3-absorbed/.opencode/skills/editit-studio/scripts/kinetic.py → testing/3-absorbed/.opencode/skills/editit-studio/scripts/lettering.py
- `alternates()` --calls--> `shape()`  [EXTRACTED]
  testing/3-absorbed/.opencode/skills/editit-studio/scripts/kinetic.py → testing/3-absorbed/.opencode/skills/editit-studio/scripts/lettering.py
- `title()` --calls--> `check_face()`  [EXTRACTED]
  testing/3-absorbed/.opencode/skills/editit-studio/scripts/kinetic.py → testing/3-absorbed/.opencode/skills/editit-studio/scripts/lettering.py

## Import Cycles
- None detected.

## Communities (122 total, 49 thin omitted)

### Community 0 - "editit-studio/scripts/fx.py"
Cohesion: 0.07
Nodes (28): _axis(), bands(), _blocks(), _check(), coarse_cut(), _endpoint(), Front, _gauss() (+20 more)

### Community 1 - "cinetic-studio/scripts/fx.py"
Cohesion: 0.07
Nodes (28): _axis(), bands(), _blocks(), _check(), coarse_cut(), _endpoint(), Front, _gauss() (+20 more)

### Community 2 - "editit-studio/scripts/motion.py"
Cohesion: 0.07
Nodes (19): area(), center_mark(), contour(), Contour, _dist(), _ease(), Exchange, exchange() (+11 more)

### Community 3 - "cinetic-studio/scripts/rhythm.py"
Cohesion: 0.18
Nodes (8): analyze(), chart(), decode(), features(), main(), pulse(), take(), tempo()

### Community 4 - "cinetic-studio/scripts/review.py"
Cohesion: 0.09
Nodes (23): audio_curve(), at(), peak(), auto_targets(), cadence(), cadence_windows(), color_headers(), color_only() (+15 more)

### Community 5 - "editit-studio/scripts/review.py"
Cohesion: 0.09
Nodes (23): audio_curve(), at(), peak(), auto_targets(), cadence(), cadence_windows(), color_headers(), color_only() (+15 more)

### Community 6 - "cinetic-studio/scripts/study.py"
Cohesion: 0.14
Nodes (16): compare(), first_look(), fit(), _frame_change(), _ink_box(), main(), metadata(), _pair_frames() (+8 more)

### Community 7 - "numpy"
Cohesion: 0.11
Nodes (19): _clip_audio(), compare(), first_look(), fit(), _frame_change(), _ink_box(), main(), metadata() (+11 more)

### Community 8 - "editit-studio/scripts/lettering.py"
Cohesion: 0.16
Nodes (14): caption(), _caption_face(), check_face(), _classify(), font_report(), FontReport, _identity(), _instance() (+6 more)

### Community 9 - "cinetic-studio/scripts/lettering.py"
Cohesion: 0.15
Nodes (12): _caption_face(), _classify(), field(), Field, font_report(), FontReport, _instance(), Line (+4 more)

### Community 10 - "editit-studio/scripts/kinetic.py"
Cohesion: 0.11
Nodes (11): alternates(), _check(), _coverage(), divide(), ink_change(), ink_contacts(), ink_mask(), Reading (+3 more)

### Community 11 - "numpy"
Cohesion: 0.23
Nodes (6): _nearest(), analyze(), main(), _measure(), samples(), summarize()

### Community 12 - "cinetic-studio/scripts/kinetic.py"
Cohesion: 0.21
Nodes (7): _check(), _coverage(), divide(), ink_change(), ink_contacts(), ink_mask(), roll()

### Community 13 - "Working commands"
Cohesion: 0.08
Nodes (24): Change a printed shape into an opening, Check color on a short proof, Choreograph a line and a change of shape, Compare two moments, Drive a small motion with a recording, Exchange a word and an image at native scale, Find a score and the right take, Follow the picture in stereo (+16 more)

### Community 14 - "Working commands"
Cohesion: 0.08
Nodes (24): Change a printed shape into an opening, Check color on a short proof, Choreograph a line and a change of shape, Compare two moments, Drive a small motion with a recording, Exchange a word and an image at native scale, Find a score and the right take, Follow the picture in stereo (+16 more)

### Community 15 - "editit-studio/scripts/listen.py"
Cohesion: 0.18
Nodes (12): check_picture(), cues(), effects(), info(), local(), main(), meter(), page() (+4 more)

### Community 16 - "subprocess"
Cohesion: 0.21
Nodes (12): check_picture(), cues(), effects(), info(), local(), main(), meter(), page() (+4 more)

### Community 17 - "edit.it — Product Spec (v1)"
Cohesion: 0.10
Nodes (20): 1.1 Vlog makers, 1.2 Product owners, 1.3 Video editors (power users), 1. Audiences, 2.1 Input contract, 2.2 Pipeline stages, 2.3 Explicit coverage of briefed features, 2. Flow A — raw footage auto-edit (+12 more)

### Community 18 - "cinetic-studio/scripts/stage.py"
Cohesion: 0.13
Nodes (8): arrive(), frame(), phase(), row_offsets(), sample_count(), settle(), track(), travel()

### Community 19 - "cinetic-studio/scripts/sound.py"
Cohesion: 0.15
Nodes (10): credited_pages(), digest(), grid(), main(), metadata(), page_id(), read(), register() (+2 more)

### Community 20 - "Active typography"
Cohesion: 0.29
Nodes (7): A different job for each effect, A phrase that makes space, Active typography, Keep a line clear at a change of ground, Keep the letters that do both jobs, Let one stroke open into letters, Protect a line while something crosses it

### Community 21 - "Active typography"
Cohesion: 0.29
Nodes (7): A different job for each effect, A phrase that makes space, Active typography, Keep a line clear at a change of ground, Keep the letters that do both jobs, Let one stroke open into letters, Protect a line while something crosses it

### Community 22 - "editit-studio/scripts/stage.py"
Cohesion: 0.11
Nodes (9): arrive(), frame(), phase(), raster_passes(), row_offsets(), sample_count(), settle(), track() (+1 more)

### Community 23 - "json"
Cohesion: 0.20
Nodes (10): credited_pages(), digest(), grid(), main(), metadata(), page_id(), read(), register() (+2 more)

### Community 24 - "edit.it — Pipeline Operating Manual (P0–P8)"
Cohesion: 0.11
Nodes (17): 1. Local Asset Cache (`assets/`), 1. Phase table (P0–P8), 2.1 Order — core sequence fixed (`[auto-edit-landscape]` §5), 2. Flow A variant — raw footage auto-edit, 2. On-Demand Download Policy, 3. Flow B variant — product explainer / launch, 4.1 Concrete constraint schema example, 4. Style DNA consumption — 16 rules become lintable constraints (+9 more)

### Community 25 - "edit.it — Pipeline Operating Manual (P0–P8)"
Cohesion: 0.11
Nodes (17): 1. Local Asset Cache (`assets/`), 1. Phase table (P0–P8), 2.1 Order — core sequence fixed (`[auto-edit-landscape]` §5), 2. Flow A variant — raw footage auto-edit, 2. On-Demand Download Policy, 3. Flow B variant — product explainer / launch, 4.1 Concrete constraint schema example, 4. Style DNA consumption — 16 rules become lintable constraints (+9 more)

### Community 26 - "Direct a launch"
Cohesion: 0.12
Nodes (17): Choose the mix for this brief, Choose the subject of the movement, Decide whether the cut deserves to ship, Develop one visual rule, Direct a launch, Direct the hardest second, Distinguish the decisions, Edit at the word level (+9 more)

### Community 27 - "Ink"
Cohesion: 0.09
Nodes (3): Ink, Opening, Placed

### Community 29 - "Ink"
Cohesion: 0.09
Nodes (3): Ink, Opening, Placed

### Community 31 - "cinetic-studio/scripts/motion.py"
Cohesion: 0.07
Nodes (19): area(), center_mark(), contour(), Contour, _dist(), _ease(), Exchange, exchange() (+11 more)

### Community 32 - "Choose a movement"
Cohesion: 0.15
Nodes (13): Advancing matte, Choose a movement, Cut for momentum, Effects for a moving edit, Focus, Ink transfer, Light on contact, Moving bands (+5 more)

### Community 33 - "mix_audio"
Cohesion: 0.19
Nodes (8): audition(), _check_picture(), _db(), _fade(), finish(), _meter(), mix_audio(), _place()

### Community 34 - "Choose a movement"
Cohesion: 0.15
Nodes (13): Advancing matte, Choose a movement, Cut for momentum, Effects for a moving edit, Focus, Ink transfer, Light on contact, Moving bands (+5 more)

### Community 35 - "Direct a launch"
Cohesion: 0.12
Nodes (17): Choose the mix for this brief, Choose the subject of the movement, Decide whether the cut deserves to ship, Develop one visual rule, Direct a launch, Direct the hardest second, Distinguish the decisions, Edit at the word level (+9 more)

### Community 36 - "edit.it — Pipeline Operating Manual (P0–P8)"
Cohesion: 0.15
Nodes (12): 1. Local Asset Cache (`assets/`), 1. Phase table (P0–P8), 2.1 Order — core sequence fixed (`[auto-edit-landscape]` §5), 2. Flow A variant — raw footage auto-edit, 2. On-Demand Download Policy, 3. Flow B variant — product explainer / launch, 4.1 Concrete constraint schema example, 4. Style DNA consumption — 16 rules become lintable constraints (+4 more)

### Community 37 - "mix_audio"
Cohesion: 0.20
Nodes (9): audition(), _db(), _decode(), _fade(), mix_audio(), music_cut(), _place(), _short() (+1 more)

### Community 38 - "MEMORY.md — persistent project memory"
Cohesion: 0.17
Nodes (11): Decisions, Goal, MEMORY.md — persistent project memory, Notes for future sessions, Open tasks, Progress, Reference material, Research findings (2026-12-15, deep dive — 6 docs in `research/`) (+3 more)

### Community 39 - "_parts"
Cohesion: 0.17
Nodes (6): _assemble(), _digest(), expose(), _parts(), render(), shutter_times()

### Community 40 - "_parts"
Cohesion: 0.17
Nodes (6): _assemble(), _digest(), expose(), _parts(), render(), shutter_times()

### Community 41 - "Phrase"
Cohesion: 0.18
Nodes (3): _ease(), Phrase, Word

### Community 42 - "editit-studio/scripts/rhythm.py"
Cohesion: 0.18
Nodes (8): analyze(), chart(), decode(), features(), main(), pulse(), take(), tempo()

### Community 44 - "Phrase"
Cohesion: 0.18
Nodes (3): _ease(), Phrase, Word

### Community 46 - "argparse"
Cohesion: 0.24
Nodes (5): analyze(), main(), _measure(), samples(), summarize()

### Community 47 - "_Flex"
Cohesion: 0.23
Nodes (3): _Flex, pressure(), _Pressure

### Community 48 - "_Flex"
Cohesion: 0.23
Nodes (3): _Flex, pressure(), _Pressure

### Community 50 - "shape"
Cohesion: 0.24
Nodes (6): alternates(), title(), caption(), check_face(), _identity(), shape()

### Community 55 - "AGENTS.md — edit.it"
Cohesion: 0.22
Nodes (8): AGENTS.md — edit.it, Blender MCP, Code search — Graphify first, not grep, Memory, Project, RULE 1 — Decompose every task, execute with subagents (non-negotiable), Skill loading, Standard practices

### Community 56 - "Workflow — task decomposition and subagent execution"
Cohesion: 0.29
Nodes (6): Anti-patterns, Dispatch prompt template, Parallelism rules, The loop, When NOT to dispatch, Workflow — task decomposition and subagent execution

### Community 57 - "Video Edit Blender Skill (`video-edit-blender`)"
Cohesion: 0.29
Nodes (6): 1. Flow Routing & P0–P8 Pipeline, 2. Iron Rules & Constraints, 3. Dynamic Asset Policy (CRITICAL), 4. References, Pipeline Phases Summary (`references/pipeline.md`), Video Edit Blender Skill (`video-edit-blender`)

### Community 58 - "Video Edit Blender Skill (`video-edit-blender`)"
Cohesion: 0.29
Nodes (6): 1. Flow Routing & P0–P8 Pipeline, 2. Iron Rules & Constraints, 3. Dynamic Asset Policy (CRITICAL), 4. References, Pipeline Phases Summary (`references/pipeline.md`), Video Edit Blender Skill (`video-edit-blender`)

### Community 59 - "Directing from the product"
Cohesion: 0.29
Nodes (7): Build from accurate material, Diagnose the weak frame, Directing from the product, Find the story in the product, Four tests before a long render, Read the best few frames, Solve continuity numerically

### Community 60 - "Visual effects and type"
Cohesion: 0.29
Nodes (7): Choose a technique that explains the action, Decide where the eye goes, Let a sound move one part, Put a real take on a timeline, Sign off on movement, Specialist geometry, Visual effects and type

### Community 61 - "Cinetic v3"
Cohesion: 0.29
Nodes (7): Build a visual argument, Build and test, Choose a treatment, Cinetic v3, Direct the words, Finish from the exported file, Score before locking picture

### Community 62 - "Directing from the product"
Cohesion: 0.29
Nodes (7): Build from accurate material, Diagnose the weak frame, Directing from the product, Find the story in the product, Four tests before a long render, Read the best few frames, Solve continuity numerically

### Community 63 - "Edit.it Studio (`editit-studio`)"
Cohesion: 0.29
Nodes (7): 1. Flow routing & P0–P8, 2. Direction standards (Cinetic — mandatory on every output), 3. Iron rules (ours — non-negotiable), 4. Vendored review, motion & sound tools, 5. Dynamic asset policy (CRITICAL), 6. References, Edit.it Studio (`editit-studio`)

### Community 64 - "Skill standard — how skills are written here"
Cohesion: 0.33
Nodes (5): Form matches the failure, Iron law, Layout, Quality bar before deploy, Skill standard — how skills are written here

### Community 65 - "RUNLOG — Case 1 (legacy)"
Cohesion: 0.33
Nodes (5): Failures / retries, Phases, RUNLOG — Case 1 (legacy), Tool calls & rough token/credit use, What helped / what hurt (agent's own note)

### Community 68 - "pair"
Cohesion: 0.29
Nodes (4): _clip_audio(), pair(), _pair_boards(), _sample_path()

### Community 69 - "_slice"
Cohesion: 0.40
Nodes (4): _decode(), music_cut(), _short(), _slice()

### Community 71 - "RUNLOG — Case 2 (cinetic-v3)"
Cohesion: 0.33
Nodes (5): Failures / retries, Phases, RUNLOG — Case 2 (cinetic-v3), Tool calls & rough token/credit use, What helped / what hurt (agent's own note)

### Community 74 - "Visual effects and type"
Cohesion: 0.29
Nodes (7): Choose a technique that explains the action, Decide where the eye goes, Let a sound move one part, Put a real take on a timeline, Sign off on movement, Specialist geometry, Visual effects and type

### Community 76 - "RUNLOG — Case 3 (absorbed)"
Cohesion: 0.33
Nodes (5): Failures / retries, Phases, RUNLOG — Case 3 (absorbed), Tool calls & rough token/credit use, What helped / what hurt (agent's own note)

### Community 77 - "Testing harness — 3-way vlog edit experiment"
Cohesion: 0.33
Nodes (5): Deliverables expected from every case, Ground rules, Results, Scoring rubric (0–5 each, filled after all runs), Testing harness — 3-way vlog edit experiment

### Community 78 - "edit.it"
Cohesion: 0.40
Nodes (4): Adding reference videos, edit.it, Layout, Rules that never change

### Community 79 - "interface"
Cohesion: 0.40
Nodes (4): interface, default_prompt, display_name, short_description

### Community 81 - "5. QA gate spec"
Cohesion: 0.40
Nodes (5): 5.1 Golden-frame strategy (6 steps, `[SYNTHESIS]` §4), 5.2 Numeric gates, 5.3 G6 packaging and G7 loudness arc, 5.4 Reviewer and unresolved thresholds, 5. QA gate spec

### Community 83 - "Case 1 — Legacy skill (`video-edit-blender`)"
Cohesion: 0.50
Nodes (3): Case 1 — Legacy skill (`video-edit-blender`), Environment facts (identical for all cases), Run rules

### Community 84 - "Case 2 — Pure Cinetic Studio v3 (`cinetic-studio`)"
Cohesion: 0.50
Nodes (3): Case 2 — Pure Cinetic Studio v3 (`cinetic-studio`), Environment facts (identical for all cases), Run rules

### Community 85 - "One place to read"
Cohesion: 0.33
Nodes (6): Balance across a short addition, Introduce depth around the line, Let a small picture take over, One place to read, Replace only the ending, Reserve the final positions

### Community 87 - "Case 3 — Absorbed skill (`editit-studio`)"
Cohesion: 0.50
Nodes (3): Case 3 — Absorbed skill (`editit-studio`), Environment facts (identical for all cases), Run rules

### Community 88 - "One place to read"
Cohesion: 0.33
Nodes (6): Balance across a short addition, Introduce depth around the line, Let a small picture take over, One place to read, Replace only the ending, Reserve the final positions

### Community 89 - "finish"
Cohesion: 0.40
Nodes (3): _check_picture(), finish(), _meter()

### Community 91 - "Upstream — Cinetic Studio v3"
Cohesion: 0.50
Nodes (3): From upstream (verbatim), Ours, Upstream — Cinetic Studio v3

## Knowledge Gaps
- **49 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Working commands` connect `Working commands` to `references/effects.md`?**
  _High betweenness centrality (0.029) - this node is a cross-community bridge._
- **Should `editit-studio/scripts/fx.py` be split into smaller, more focused modules?**
  _Cohesion score 0.07486338797814207 - nodes in this community are weakly interconnected._
- **Why does `_check()` connect `editit-studio/scripts/kinetic.py` to `PixelPass`, `Phrase`, `SharedText`, `cinetic-studio/scripts/sound.py`, `InkFlow`?**
  _High betweenness centrality (0.025) - this node is a cross-community bridge._
- **Should `cinetic-studio/scripts/fx.py` be split into smaller, more focused modules?**
  _Cohesion score 0.07062146892655367 - nodes in this community are weakly interconnected._
- **Why does `_Pressure` connect `_Flex` to `editit-studio/scripts/rhythm.py`?**
  _High betweenness centrality (0.018) - this node is a cross-community bridge._
- **Should `editit-studio/scripts/motion.py` be split into smaller, more focused modules?**
  _Cohesion score 0.06659619450317125 - nodes in this community are weakly interconnected._
- **Should `cinetic-studio/scripts/review.py` be split into smaller, more focused modules?**
  _Cohesion score 0.09047619047619047 - nodes in this community are weakly interconnected._