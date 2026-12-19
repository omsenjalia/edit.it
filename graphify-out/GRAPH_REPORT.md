# Graph Report - edit.it  (2026-12-19)

## Corpus Check
- 101 files · ~263,201 words
- Verdict: corpus is large enough that graph structure adds value.
- Unclassified: 5 file(s) not represented in the graph (top: (none) 4, .jsonc 1)

## Summary
- 2163 nodes · 3919 edges · 202 communities (113 shown, 89 thin omitted)
- Extraction: 99% EXTRACTED · 1% INFERRED · 0% AMBIGUOUS · INFERRED: 24 edges (avg confidence: 0.85)
- Token cost: 0 input · 0 output

## Graph Freshness
- Built from commit: `50bcac35`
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
- Visual effects and type
- Visual effects and type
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
- cv2
- 4-absorbed-v2/.opencode/skills/editit-studio/scripts/motion.py
- InkFlow
- 4-absorbed-v2/.opencode/skills/editit-studio/scripts/study.py
- SharedText
- InkFlow
- AGENTS.md — edit.it
- Workflow — task decomposition and subagent execution
- Video Edit Blender Skill (`video-edit-blender`)
- Video Edit Blender Skill (`video-edit-blender`)
- Directing from the product
- 4-absorbed-v2/.opencode/skills/editit-studio/scripts/review.py
- Cinetic v3
- Directing from the product
- Edit.it Studio (`editit-studio`)
- Skill standard — how skills are written here
- RUNLOG — Case 1 (legacy)
- PixelPass
- argparse
- re
- 4-absorbed-v2/.opencode/skills/editit-studio/scripts/kinetic.py
- RUNLOG — Case 2 (cinetic-v3)
- PixelPass
- 4-absorbed-v2/.opencode/skills/editit-studio/scripts/lettering.py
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
- 4-absorbed-v2/.opencode/skills/editit-studio/scripts/listen.py
- Ink
- 4-absorbed-v2/.opencode/skills/editit-studio/scripts/sound.py
- Working commands
- edit.it — Pipeline Operating Manual (P0–P8)
- 4-absorbed-v2/.opencode/skills/editit-studio/scripts/stage.py
- tempfile
- Pose
- 4-absorbed-v2/.opencode/skills/editit-studio/scripts/rhythm.py
- mix_audio
- numpy
- How to work (binding order)
- Direct a launch
- Active typography
- properties
- _Flex
- _parts
- editit_conform.py
- contour
- editit tool reference
- Phrase
- Cue
- 4-absorbed-v2/.opencode/skills/editit-studio/scripts/tempo.py
- Placed
- Choose a movement
- style_dna.schema.json
- constraints
- constraints
- SharedText
- field
- .read
- Directing from the product
- Fields
- InkFlow
- field
- Polyline
- 4-absorbed-v2/.opencode/skills/editit-studio/references/craft/launch.md
- Visual effects and type
- Choreograph a line and a change of shape
- additionalProperties
- PixelPass
- RUNLOG — Case 4 (absorbed v2)
- find_hit
- Span
- finish
- Opening
- Case 4 — Absorbed v2 (`editit-studio`)
- Put the words in motion
- duration
- fps
- loudness
- no_black_windows
- no_dead_air
- no_trailing_black
- true_peak
- Opening
- finish
- reveal_mask
- Upstream — Cinetic Studio v3
- raster_passes
- handoff
- raster_passes
- editit-studio v2 — what changed from absorbed v1 and why
- 1-legacy/.pi/mcp.json
- 2-cinetic-v3/.pi/mcp.json
- 3-absorbed/.pi/mcp.json
- 4-absorbed-v2/.pi/mcp.json
- RUN_PROMPT.md

## God Nodes (most connected - your core abstractions)
1. `inspect()` - 18 edges
2. `inspect()` - 18 edges
3. `inspect()` - 18 edges
4. `_check()` - 16 edges
5. `_check()` - 16 edges
6. `_check()` - 16 edges
7. `frame()` - 15 edges
8. `frame()` - 15 edges
9. `frame()` - 15 edges
10. `Working commands` - 14 edges

## Surprising Connections (you probably didn't know these)
- `main()` --calls--> `render()`  [EXTRACTED]
  testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/fx_preview.py → testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/stage.py
- `title()` --calls--> `check_face()`  [EXTRACTED]
  testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/kinetic.py → testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/lettering.py
- `title()` --calls--> `shape()`  [EXTRACTED]
  testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/kinetic.py → testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/lettering.py
- `alternates()` --calls--> `check_face()`  [EXTRACTED]
  testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/kinetic.py → testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/lettering.py
- `alternates()` --calls--> `shape()`  [EXTRACTED]
  testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/kinetic.py → testing/2-cinetic-v3/.opencode/skills/cinetic-studio/scripts/lettering.py

## Import Cycles
- None detected.

## Communities (202 total, 89 thin omitted)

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
Cohesion: 0.16
Nodes (8): analyze(), chart(), decode(), features(), main(), pulse(), take(), tempo()

### Community 4 - "cinetic-studio/scripts/review.py"
Cohesion: 0.10
Nodes (23): audio_curve(), at(), peak(), auto_targets(), cadence(), cadence_windows(), color_headers(), color_only() (+15 more)

### Community 5 - "editit-studio/scripts/review.py"
Cohesion: 0.09
Nodes (23): audio_curve(), at(), peak(), auto_targets(), cadence(), cadence_windows(), color_headers(), color_only() (+15 more)

### Community 6 - "cinetic-studio/scripts/study.py"
Cohesion: 0.09
Nodes (22): _clip_audio(), compare(), _Contact, first_look(), fit(), _frame_change(), _ink_box(), main() (+14 more)

### Community 7 - "numpy"
Cohesion: 0.11
Nodes (20): _clip_audio(), compare(), first_look(), fit(), _frame_change(), _ink_box(), main(), metadata() (+12 more)

### Community 8 - "editit-studio/scripts/lettering.py"
Cohesion: 0.16
Nodes (14): caption(), _caption_face(), check_face(), _classify(), font_report(), FontReport, _identity(), _instance() (+6 more)

### Community 9 - "cinetic-studio/scripts/lettering.py"
Cohesion: 0.16
Nodes (13): caption(), _caption_face(), check_face(), _classify(), font_report(), FontReport, _identity(), _instance() (+5 more)

### Community 10 - "editit-studio/scripts/kinetic.py"
Cohesion: 0.10
Nodes (10): alternates(), _check(), _coverage(), divide(), ink_change(), ink_contacts(), ink_mask(), roll() (+2 more)

### Community 11 - "numpy"
Cohesion: 0.23
Nodes (5): analyze(), main(), _measure(), samples(), summarize()

### Community 12 - "cinetic-studio/scripts/kinetic.py"
Cohesion: 0.11
Nodes (11): alternates(), _check(), _coverage(), divide(), ink_change(), ink_contacts(), ink_mask(), Reading (+3 more)

### Community 13 - "Working commands"
Cohesion: 0.08
Nodes (24): Change a printed shape into an opening, Check color on a short proof, Choreograph a line and a change of shape, Compare two moments, Drive a small motion with a recording, Exchange a word and an image at native scale, Find a score and the right take, Follow the picture in stereo (+16 more)

### Community 14 - "Working commands"
Cohesion: 0.08
Nodes (24): Change a printed shape into an opening, Check color on a short proof, Choreograph a line and a change of shape, Compare two moments, Drive a small motion with a recording, Exchange a word and an image at native scale, Find a score and the right take, Follow the picture in stereo (+16 more)

### Community 15 - "editit-studio/scripts/listen.py"
Cohesion: 0.21
Nodes (12): check_picture(), cues(), effects(), info(), local(), main(), meter(), page() (+4 more)

### Community 16 - "subprocess"
Cohesion: 0.20
Nodes (12): check_picture(), cues(), effects(), info(), local(), main(), meter(), page() (+4 more)

### Community 17 - "edit.it — Product Spec (v1)"
Cohesion: 0.10
Nodes (20): 1.1 Vlog makers, 1.2 Product owners, 1.3 Video editors (power users), 1. Audiences, 2.1 Input contract, 2.2 Pipeline stages, 2.3 Explicit coverage of briefed features, 2. Flow A — raw footage auto-edit (+12 more)

### Community 18 - "cinetic-studio/scripts/stage.py"
Cohesion: 0.11
Nodes (8): arrive(), frame(), phase(), row_offsets(), sample_count(), settle(), track(), travel()

### Community 19 - "cinetic-studio/scripts/sound.py"
Cohesion: 0.18
Nodes (10): credited_pages(), digest(), grid(), main(), metadata(), page_id(), read(), register() (+2 more)

### Community 20 - "Visual effects and type"
Cohesion: 0.14
Nodes (14): A different job for each effect, A phrase that makes space, Active typography, Choose a technique that explains the action, Decide where the eye goes, Keep a line clear at a change of ground, Keep the letters that do both jobs, Let a sound move one part (+6 more)

### Community 21 - "Visual effects and type"
Cohesion: 0.14
Nodes (14): A different job for each effect, A phrase that makes space, Active typography, Choose a technique that explains the action, Decide where the eye goes, Keep a line clear at a change of ground, Keep the letters that do both jobs, Let a sound move one part (+6 more)

### Community 22 - "editit-studio/scripts/stage.py"
Cohesion: 0.14
Nodes (8): arrive(), frame(), phase(), row_offsets(), sample_count(), settle(), track(), travel()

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

### Community 31 - "cinetic-studio/scripts/motion.py"
Cohesion: 0.14
Nodes (11): center_mark(), _ease(), Exchange, exchange(), _finite(), imprint(), Imprint, quad_gap() (+3 more)

### Community 32 - "Choose a movement"
Cohesion: 0.15
Nodes (13): Advancing matte, Choose a movement, Cut for momentum, Effects for a moving edit, Focus, Ink transfer, Light on contact, Moving bands (+5 more)

### Community 33 - "mix_audio"
Cohesion: 0.18
Nodes (10): audition(), _db(), _decode(), _fade(), _meter(), mix_audio(), music_cut(), _place() (+2 more)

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
Cohesion: 0.18
Nodes (10): audition(), _db(), _decode(), _fade(), _meter(), mix_audio(), music_cut(), _place() (+2 more)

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
Cohesion: 0.17
Nodes (9): analyze(), chart(), decode(), features(), main(), pressure(), pulse(), take() (+1 more)

### Community 44 - "Phrase"
Cohesion: 0.18
Nodes (3): _ease(), Phrase, Word

### Community 46 - "argparse"
Cohesion: 0.25
Nodes (5): analyze(), main(), _measure(), samples(), summarize()

### Community 47 - "_Flex"
Cohesion: 0.23
Nodes (3): _Flex, pressure(), _Pressure

### Community 49 - "cv2"
Cohesion: 0.07
Nodes (28): _axis(), bands(), _blocks(), _check(), coarse_cut(), _endpoint(), Front, _gauss() (+20 more)

### Community 50 - "4-absorbed-v2/.opencode/skills/editit-studio/scripts/motion.py"
Cohesion: 0.07
Nodes (19): area(), center_mark(), contour(), Contour, _dist(), _ease(), Exchange, exchange() (+11 more)

### Community 52 - "4-absorbed-v2/.opencode/skills/editit-studio/scripts/study.py"
Cohesion: 0.09
Nodes (22): _clip_audio(), compare(), _Contact, first_look(), fit(), _frame_change(), _ink_box(), main() (+14 more)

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

### Community 60 - "4-absorbed-v2/.opencode/skills/editit-studio/scripts/review.py"
Cohesion: 0.09
Nodes (23): audio_curve(), at(), peak(), auto_targets(), cadence(), cadence_windows(), color_headers(), color_only() (+15 more)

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
Cohesion: 0.25
Nodes (7): Deliverables (receipt), Environment / intake facts (P0–P1), Failures / retries, Phases, RUNLOG — Case 1 (legacy `video-edit-blender`), Tool calls & rough token/credit use, What helped / what hurt (agent's own note)

### Community 68 - "argparse"
Cohesion: 0.11
Nodes (14): extract_16k_mono(), main(), transcribe_one(), main(), main(), make_sheet(), scan_glitches(), lint() (+6 more)

### Community 69 - "re"
Cohesion: 0.11
Nodes (16): ffprobe_json(), _frac(), frames_gray(), list_clips(), measure_loudness(), measure_short_term(), natural_key(), parse_blackdetect() (+8 more)

### Community 70 - "4-absorbed-v2/.opencode/skills/editit-studio/scripts/kinetic.py"
Cohesion: 0.11
Nodes (11): alternates(), _check(), _coverage(), divide(), ink_change(), ink_contacts(), ink_mask(), Reading (+3 more)

### Community 71 - "RUNLOG — Case 2 (cinetic-v3)"
Cohesion: 0.33
Nodes (5): Failures / retries, Phases, RUNLOG — Case 2 (cinetic-v3), Tool calls & rough token/credit use, What helped / what hurt (agent's own note)

### Community 74 - "4-absorbed-v2/.opencode/skills/editit-studio/scripts/lettering.py"
Cohesion: 0.16
Nodes (14): caption(), _caption_face(), check_face(), _classify(), font_report(), FontReport, _identity(), _instance() (+6 more)

### Community 76 - "RUNLOG — Case 3 (absorbed)"
Cohesion: 0.29
Nodes (6): Failures / retries, Final measured results (decoded exports), Phases, RUNLOG — Case 3 (absorbed `editit-studio`), Tool calls & rough token/credit use, What helped / what hurt (agent's own note)

### Community 77 - "Testing harness — 3-way vlog edit experiment"
Cohesion: 0.25
Nodes (7): Deliverables expected from every case, First 3-way results (user verdict after ~3 h, before scoring), Ground rules, How to run, Results, Scoring rubric (0–5 each, filled after all runs), Testing harness — 3-way vlog edit experiment

### Community 78 - "edit.it"
Cohesion: 0.33
Nodes (5): edit.it, Layout, Related repos (all public), Rules that never change, What was learned (vlog test, 11 Gujarati clips, FHD60)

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

### Community 91 - "Upstream — Cinetic Studio v3"
Cohesion: 0.50
Nodes (3): From upstream (verbatim), Ours, Upstream — Cinetic Studio v3

### Community 122 - "4-absorbed-v2/.opencode/skills/editit-studio/scripts/listen.py"
Cohesion: 0.19
Nodes (12): check_picture(), cues(), effects(), info(), local(), main(), meter(), page() (+4 more)

### Community 124 - "4-absorbed-v2/.opencode/skills/editit-studio/scripts/sound.py"
Cohesion: 0.19
Nodes (10): credited_pages(), digest(), grid(), main(), metadata(), page_id(), read(), register() (+2 more)

### Community 125 - "Working commands"
Cohesion: 0.11
Nodes (18): Check color on a short proof, Compare two moments, Drive a small motion with a recording, Find a score and the right take, Follow the picture in stereo, Keep the camera and event in agreement, Keep type sharp through a camera move, Listen against one picture (+10 more)

### Community 126 - "edit.it — Pipeline Operating Manual (P0–P8)"
Cohesion: 0.11
Nodes (17): 1. Local Asset Cache (`assets/`), 1. Phase table (P0–P8), 2.1 Order — core sequence fixed (`[auto-edit-landscape]` §5), 2. Flow A variant — raw footage auto-edit, 2. On-Demand Download Policy, 3. Flow B variant — product explainer / launch, 4.1 Concrete constraint schema example, 4. Style DNA consumption — 16 rules become lintable constraints (+9 more)

### Community 127 - "4-absorbed-v2/.opencode/skills/editit-studio/scripts/stage.py"
Cohesion: 0.14
Nodes (8): arrive(), frame(), phase(), row_offsets(), sample_count(), settle(), track(), travel()

### Community 128 - "tempfile"
Cohesion: 0.23
Nodes (11): cmd_build(), cmd_mux(), db(), duck_envelope(), fade_edges(), fit_len(), load_stereo(), loop_with_crossfade() (+3 more)

### Community 130 - "4-absorbed-v2/.opencode/skills/editit-studio/scripts/rhythm.py"
Cohesion: 0.19
Nodes (8): analyze(), chart(), decode(), features(), main(), pulse(), take(), tempo()

### Community 131 - "mix_audio"
Cohesion: 0.18
Nodes (10): audition(), _db(), _decode(), _fade(), _meter(), mix_audio(), music_cut(), _place() (+2 more)

### Community 132 - "numpy"
Cohesion: 0.44
Nodes (11): chime(), click(), _env_ad(), impact(), main(), _norm(), pop(), riser() (+3 more)

### Community 133 - "How to work (binding order)"
Cohesion: 0.14
Nodes (13): edit.it Studio v2 (`editit-studio`), How to work (binding order), Iron rules, P1 — Intake, transcript, apples-to-apples analysis, P2 — Story, hook, graphics plan, Style DNA (cinetic-first), P3 — Timelines + lint (blocks build), P4 — Build: conforms, graphic plates, picture, P5 — Draft + review gate (+5 more)

### Community 134 - "Direct a launch"
Cohesion: 0.15
Nodes (13): Choose the subject of the movement, Decide whether the cut deserves to ship, Develop one visual rule, Direct a launch, Direct the hardest second, Distinguish the decisions, Edit at the word level, Invent from a product alone (+5 more)

### Community 135 - "Active typography"
Cohesion: 0.15
Nodes (13): A different job for each effect, A phrase that makes space, Active typography, Balance across a short addition, Introduce depth around the line, Keep a line clear at a change of ground, Keep the letters that do both jobs, Let a small picture take over (+5 more)

### Community 136 - "properties"
Cohesion: 0.15
Nodes (13): properties, enum, type, enum, type, type, comparator, field (+5 more)

### Community 137 - "_Flex"
Cohesion: 0.23
Nodes (3): _Flex, pressure(), _Pressure

### Community 138 - "_parts"
Cohesion: 0.17
Nodes (6): _assemble(), _digest(), expose(), _parts(), render(), shutter_times()

### Community 139 - "editit_conform.py"
Cohesion: 0.35
Nodes (7): conform_beats(), build_beat(), probe(), conform_clips(), build(), even(), main()

### Community 140 - "contour"
Cohesion: 0.20
Nodes (6): area(), contour(), Contour, _dist(), _poly(), _walk()

### Community 141 - "editit tool reference"
Cohesion: 0.18
Nodes (10): Cinetic tools (vendored, unchanged — full reference in references/craft/tools.md), editit_asr.py — P1 transcript (word timestamps, cached), editit_assemble.py — concatenate beat clips, editit_conform.py — CFR-60 all-intra conforms, editit_intake.py — P1 probe, glitch scan, contact sheets, editit_lint.py — P3 timeline linter (blocks build), editit_mix.py — mix, master, mux, editit_qc.py — G1 clip QC + master delivery gate (+2 more)

### Community 142 - "Phrase"
Cohesion: 0.18
Nodes (3): _ease(), Phrase, Word

### Community 144 - "4-absorbed-v2/.opencode/skills/editit-studio/scripts/tempo.py"
Cohesion: 0.25
Nodes (5): analyze(), main(), _measure(), samples(), summarize()

### Community 146 - "Choose a movement"
Cohesion: 0.20
Nodes (10): Advancing matte, Choose a movement, Focus, Ink transfer, Light on contact, Moving bands, Open a seam, Passing images (+2 more)

### Community 147 - "style_dna.schema.json"
Cohesion: 0.22
Nodes (8): $comment, examples, longform_16x9, shortform_9x16, metrics_available, $schema, title, type

### Community 148 - "constraints"
Cohesion: 0.22
Nodes (9): comparator, field, threshold, comparator, field, threshold, caption_words_max, captions_coverage (+1 more)

### Community 149 - "constraints"
Cohesion: 0.22
Nodes (9): cut_sync, hook_under_3s, comparator, field, threshold, comparator, field, threshold (+1 more)

### Community 153 - "Directing from the product"
Cohesion: 0.25
Nodes (7): Build from accurate material, Diagnose the weak frame, Directing from the product, Find the story in the product, Four tests before a long render, Read the best few frames, Solve continuity numerically

### Community 154 - "Fields"
Cohesion: 0.25
Nodes (7): acts[] (optional), Aspect notes (Flow A), beats[] (required, non-empty), Fields, meta (required), style_dna.constraints (optional but recommended), Timeline JSON schema (v1)

### Community 158 - "4-absorbed-v2/.opencode/skills/editit-studio/references/craft/launch.md"
Cohesion: 0.43
Nodes (3): Cut for momentum, Effects for a moving edit, Review the weak seconds

### Community 159 - "Visual effects and type"
Cohesion: 0.29
Nodes (7): Choose a technique that explains the action, Decide where the eye goes, Let a sound move one part, Put a real take on a timeline, Sign off on movement, Specialist geometry, Visual effects and type

### Community 160 - "Choreograph a line and a change of shape"
Cohesion: 0.33
Nodes (6): Change a printed shape into an opening, Choreograph a line and a change of shape, Exchange a word and an image at native scale, Lead with the change in material, Let a line of type travel with the material, Let the tip leave the mark

### Community 161 - "additionalProperties"
Cohesion: 0.33
Nodes (6): required, type, additionalProperties, type, properties, constraints

### Community 163 - "RUNLOG — Case 4 (absorbed v2)"
Cohesion: 0.33
Nodes (5): Failures / retries, Phases, RUNLOG — Case 4 (absorbed v2), Tool calls & rough token/credit use, What helped / what hurt (agent's own note)

### Community 168 - "Case 4 — Absorbed v2 (`editit-studio`)"
Cohesion: 0.50
Nodes (3): Case 4 — Absorbed v2 (`editit-studio`), Environment facts (identical for all cases), Run rules

### Community 169 - "Put the words in motion"
Cohesion: 0.50
Nodes (4): Choose the mix for this brief, Put the words in motion, Tempo has more than one clock, Test the motion on the board

### Community 170 - "duration"
Cohesion: 0.50
Nodes (4): duration, comparator, field, threshold

### Community 171 - "fps"
Cohesion: 0.50
Nodes (4): fps, comparator, field, threshold

### Community 172 - "loudness"
Cohesion: 0.50
Nodes (4): loudness, comparator, field, threshold

### Community 173 - "no_black_windows"
Cohesion: 0.50
Nodes (4): no_black_windows, comparator, field, threshold

### Community 174 - "no_dead_air"
Cohesion: 0.50
Nodes (4): no_dead_air, comparator, field, threshold

### Community 175 - "no_trailing_black"
Cohesion: 0.50
Nodes (4): no_trailing_black, comparator, field, threshold

### Community 176 - "true_peak"
Cohesion: 0.50
Nodes (4): true_peak, comparator, field, threshold

### Community 180 - "Upstream — Cinetic Studio v3"
Cohesion: 0.50
Nodes (3): From upstream (verbatim), Ours, Upstream — Cinetic Studio v3

## Knowledge Gaps
- **89 thin communities (<3 nodes) omitted from report** — run `graphify query` to explore isolated nodes.

## Suggested Questions
_Questions this graph is uniquely positioned to answer:_

- **Why does `Ink` connect `Ink` to `editit-studio/scripts/lettering.py`, `Phrase`, `field`?**
  _High betweenness centrality (0.019) - this node is a cross-community bridge._
- **Should `editit-studio/scripts/fx.py` be split into smaller, more focused modules?**
  _Cohesion score 0.07062146892655367 - nodes in this community are weakly interconnected._
- **Why does `Cue` connect `Cue` to `finish`, `mix_audio`, `4-absorbed-v2/.opencode/skills/editit-studio/scripts/stage.py`?**
  _High betweenness centrality (0.017) - this node is a cross-community bridge._
- **Should `cinetic-studio/scripts/fx.py` be split into smaller, more focused modules?**
  _Cohesion score 0.07062146892655367 - nodes in this community are weakly interconnected._
- **Why does `Pose` connect `Pose` to `cinetic-studio/scripts/stage.py`?**
  _High betweenness centrality (0.012) - this node is a cross-community bridge._
- **Should `editit-studio/scripts/motion.py` be split into smaller, more focused modules?**
  _Cohesion score 0.0664451827242525 - nodes in this community are weakly interconnected._
- **Should `cinetic-studio/scripts/review.py` be split into smaller, more focused modules?**
  _Cohesion score 0.09759759759759759 - nodes in this community are weakly interconnected._