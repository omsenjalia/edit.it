# Blender VSE as scriptable editing engine — research for Flow A

Scope: can raw-footage auto-editing (cut/color/SFX/music, shortform+longform) run through Blender VSE via bpy/MCP instead of Premiere/ffmpeg/Descript?
Researched Dec 2026 against Blender **5.3** docs (current `latest` manual and `current` Python API). Note: Blender 5.x renamed the whole VSE data model — `bpy.types.Sequence` is gone; the base class is now [`bpy.types.Strip`](https://docs.blender.org/api/current/bpy.types.Strip.html), and `scene.sequence_editor.sequences` is now [`scene.sequence_editor.strips`](https://docs.blender.org/api/current/bpy.types.StripsTopLevel.html). Any 4.x-era snippet you find online (`frame_final_start`, `sequences.new_movie`) is deprecated as of 5.1 ([MovieStrip API](https://docs.blender.org/api/current/bpy.types.MovieStrip.html): `frame_final_start` → `left_handle`, `animation_offset_start` → `content_trim_start`, removal planned 6.0).

---

## 1. Capability inventory

Status key: **OK** = first-class and scriptable, **PARTIAL** = works but weak/manual, **NO** = not available in VSE.

| # | Capability | bpy API / operator | Status | Evidence |
|---|---|---|---|---|
| 1 | Create sequencer on a scene (headless) | `scene.sequence_editor_create()`, `scene.sequence_editor` | OK | [SequenceEditor](https://docs.blender.org/api/current/bpy.types.SequenceEditor.html) (References: `Scene.sequence_editor_create`) |
| 2 | Add movie strip from file | `scene.sequence_editor.strips.new_movie(name, filepath, channel, frame_start)` or `bpy.ops.sequencer.movie_strip_add()` | OK | [StripsTopLevel](https://docs.blender.org/api/current/bpy.types.StripsTopLevel.html), [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html) |
| 3 | Add sound / image / scene / clip / mask / meta / color / text strips | `new_sound`, `new_image`, `new_scene`, `new_clip`, `new_mask`, `new_meta`, `new_effect(type='TEXT'|'COLOR')` | OK | [StripsTopLevel](https://docs.blender.org/api/current/bpy.types.StripsTopLevel.html) |
| 4 | Effect strip types (crossfade, wipe, blur, blend modes, adjustment, multicam, compositor) | `strips.new_effect(type=...)` — enum `CROSS, ADD, SUBTRACT, ALPHA_OVER, ALPHA_UNDER, GAMMA_CROSS, COMPOSITOR, MULTIPLY, WIPE, GLOW, COLOR, SPEED, MULTICAM, ADJUSTMENT, GAUSSIAN_BLUR, TEXT, COLORMIX` | OK | [StripsTopLevel](https://docs.blender.org/api/current/bpy.types.StripsTopLevel.html), [effect_strip_add](https://docs.blender.org/api/current/bpy.ops.sequencer.html) |
| 5 | Razor / split (cut at frame) | `bpy.ops.sequencer.split(frame=, channel=, type='SOFT'\|'HARD', only_selected=, remove_gaps=)`, `Strip.split()`, `bpy.ops.sequencer.box_blade()` | OK | [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html), [Strip](https://docs.blender.org/api/current/bpy.types.Strip.html) |
| 6 | Trim (in/out handles) | `strip.left_handle` / `strip.right_handle` (5.x), `bpy.ops.sequencer.ripple_trim(side=)`, `slip()` | OK | [Strip](https://docs.blender.org/api/current/bpy.types.Strip.html), [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html) |
| 7 | Ripple edit (delete/trim and close gaps, ripple markers) | `bpy.ops.sequencer.ripple_delete(all_channels=, markers=, clear_ranges=)`, `ripple_trim()`; overlap modes Ripple/Overwrite/Shuffle | OK | [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html), [Editing Strips manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/editing.html) |
| 8 | Roll / swap / move / snap | `bpy.ops.sequencer.swap(side=)`, `snap(frame=, side=, keep_offset=)`, `duplicate_move`, `seq_slide` | OK | [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html) |
| 9 | Grouping (nesting) | `bpy.ops.sequencer.meta_make/meta_toggle/meta_separate()`, `strips.new_meta()`, `Strip.move_to_meta()` | OK | [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html), [Strip](https://docs.blender.org/api/current/bpy.types.Strip.html) |
| 10 | Timeline markers (cut anchors) | `bpy.types.TimelineMarker` (`frame`, `name`, `camera`), `bpy.ops.marker.*` | OK | [TimelineMarker](https://docs.blender.org/api/current/bpy.types.TimelineMarker.html) |
| 11 | Speed ramp / timewarp | `SpeedControlStrip.speed_control` (`STRETCH/MULTIPLY/FRAME_NUMBER/LENGTH`), `speed_factor`, keyframable `speed_frame_number` | OK | [SpeedControlStrip](https://docs.blender.org/api/current/bpy.types.SpeedControlStrip.html), [Speed Control manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/strips/effects/speed_control.html) |
| 12 | Retiming keys (5.x segment speed, slide edits) | `bpy.ops.sequencer.retiming_key_add/retiming_key_delete/retiming_segment_speed_set/retiming_reset()`, `retiming_freeze_frame_add()`, `retiming_transition_add()`, `strip.retiming_keys` | OK | [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html) |
| 13 | Freeze frames | `retiming_freeze_frame_add` (5.x) / hold by extending handle past source end (renders as last-frame hold) | OK | [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html), [Editing Strips manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/editing.html) |
| 14 | Reverse playback | `strip.use_reverse_frames`, negative `speed_factor` | OK | [MovieStrip](https://docs.blender.org/api/current/bpy.types.MovieStrip.html), [Speed Control manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/strips/effects/speed_control.html) |
| 15 | Optical-flow retiming (Twixtor-style slow-mo) | only frame crossfade: `SpeedControlStrip.use_frame_interpolate` ("crossfade blending between current and next frame"); compositor [Retime node](https://docs.blender.org/manual/en/latest/compositing/types/utilities/retime.html) also skips/repeats frames — no motion vectors | **NO** | [SpeedControlStrip](https://docs.blender.org/api/current/bpy.types.SpeedControlStrip.html), [Retime node manual](https://docs.blender.org/manual/en/latest/compositing/types/utilities/retime.html) |
| 16 | Transitions (crossfade, gamma cross, wipe, sound crossfade) | effect strips `CROSS/GAMMA_CROSS/WIPE`, `bpy.ops.sequencer.crossfade_sounds()` | OK | [StripsTopLevel](https://docs.blender.org/api/current/bpy.types.StripsTopLevel.html), [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html) |
| 17 | Text / titles / captions | `TextStrip`: `text`, `font`, `font_size`, `location`, `alignment_x`, `box_color/box_roundness`, `outline_*`, `shadow_*`, `wrap_width`, bold/italic | OK (static) | [TextStrip](https://docs.blender.org/api/current/bpy.types.TextStrip.html) |
| 18 | Animated text / motion graphics (per-char animation, kinetic type) | TextStrip has no per-character or per-word animation data; only whole-strip transforms are animatable | **NO** (do it in 3D scene strip or compositor) | [TextStrip](https://docs.blender.org/api/current/bpy.types.TextStrip.html) (property list) |
| 19 | Adjustment layer (grade many strips at once) | effect type `ADJUSTMENT` + strip modifiers | OK | [StripsTopLevel](https://docs.blender.org/api/current/bpy.types.StripsTopLevel.html), [Strip Modifiers manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/modifiers/index.html) |
| 20 | Per-strip color: saturation / multiply (legacy) | `strip.color_saturation`, `strip.color_multiply`, `strip.multiply_alpha` | OK | [MovieStrip](https://docs.blender.org/api/current/bpy.types.MovieStrip.html), [Strip manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/strips/strip_properties.html) |
| 21 | Per-strip grading: brightness/contrast, color balance, curves, hue correct, white balance, tonemap | `strip.modifiers.new(...)` — subclasses `BrightContrastModifier`, `ColorBalanceModifier`, `CurvesModifier`, `HueCorrectModifier`, `WhiteBalanceModifier`, `SequencerTonemapModifierData` | OK | [StripModifier](https://docs.blender.org/api/current/bpy.types.StripModifier.html), [Strip Modifiers manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/modifiers/index.html) |
| 22 | Extra 5.x looks: bloom, chromatic aberration, film grain, sensor noise, vignette, sepia, split toning, tune image, unsharp mask | same modifier stack (image modifiers) | OK | [Strip Modifiers manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/modifiers/index.html) |
| 23 | Arbitrary node-based grading per strip | `SequencerCompositorModifierData` (compositor node group as strip modifier, incl. **asset** node groups) + effect type `COMPOSITOR` | OK | [StripModifier](https://docs.blender.org/api/current/bpy.types.StripModifier.html), [Strip Modifiers manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/modifiers/index.html) |
| 24 | Apply a `.cube` 3D LUT in the sequencer | no LUT modifier in the API subclass list; no LUT class in the [API index](https://docs.blender.org/api/current/genindex.html); native path is an OCIO config `Look`, which the sequencer does not expose per-strip | **NO** natively (OCIO config look / LUT add-ons / external `lut3d` filter) | [StripModifier](https://docs.blender.org/api/current/bpy.types.StripModifier.html), [BA: apply LUT to movie strips in VSE](https://blenderartists.org/t/apply-lut-to-movie-strips-in-vse/1464553) (2024, unanswered), [LUT exporter add-on](https://extensions.blender.org/add-ons/blender-lut-exporter/) |
| 25 | Audio volume / pan / offset / mono / preserve pitch | `SoundStrip.volume`, `pan`, `sound_offset`, `pitch_correction`, `show_waveform` | OK | [SoundStrip](https://docs.blender.org/api/current/bpy.types.SoundStrip.html), [Strip manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/strips/strip_properties.html) |
| 26 | Audio fades | `bpy.ops.sequencer.fades_add(duration_seconds=, type='IN_OUT')`, `fades_clear()`, `crossfade_sounds()` | OK | [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html) |
| 27 | Audio effects (EQ, echo, pitch) | strip modifiers `SoundEqualizerModifier`, `EchoModifier`, `PitchModifier` | OK | [StripModifier](https://docs.blender.org/api/current/bpy.types.StripModifier.html), [Strip Modifiers manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/modifiers/index.html) |
| 28 | Automatic audio ducking (sidechain) | no sidechain/compressor in VSE; community thread explicitly wishes Blender could analyse audio levels to drive other channels; third-party scripts only | **NO** | [BA: Audio ducking using Blender VSE](https://blenderartists.org/t/audio-ducking-using-blender-vse-audacity/1128361), [blender-vse-audio-ducker](https://github.com/deifyed/blender-vse-audio-ducker) |
| 29 | Mixing multiple tracks + audio in final file | multi-channel timeline (channels 1–128), FFmpeg `audio_codec` (AAC/Opus/MP3/…), `audio_mixrate`, `audio_volume`; audio rendered from Render menu | OK | [FFmpegSettings](https://docs.blender.org/api/current/bpy.types.FFmpegSettings.html), [Audio Rendering manual](https://docs.blender.org/manual/en/latest/render/output/audio/introduction.html) |
| 30 | Reframe 16:9 ↔ 9:16 (scale + crop) | `strip.transform` (`offset_x/y`, `scale_x/y`, `rotation`, `origin`, `filter`), `strip.crop` (`min/max_x/y`); output size via `scene.render.resolution_x/y` | OK | [StripTransform](https://docs.blender.org/api/current/bpy.types.StripTransform.html), [StripCrop](https://docs.blender.org/api/current/bpy.types.StripCrop.html), [Strip manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/strips/strip_properties.html), [RenderSettings](https://docs.blender.org/api/current/bpy.types.RenderSettings.html) |
| 31 | Safe areas / guides in preview | Preview overlay toggle `Safe Areas` + composition guides | OK (preview only, not burned in) | [Sequencer Preview Overlays](https://docs.blender.org/manual/en/latest/editors/video_sequencer/preview/display/overlays.html) |
| 32 | Data-driven cut decisions inside Blender | no built-in scene/silence detection; markers + `split` are the primitives, detection must come from outside (or old PIL-based scripts) | PARTIAL | [BA: automatic scene detection in sequencer](https://blenderartists.org/t/automatic-scene-detection-in-sequencer/421946), [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html) |
| 33 | Proxies (draft-resolution preview) | `bpy.ops.sequencer.enable_proxies(proxy_25/50/75/100=)`, `rebuild_proxy()`, `strip.use_proxy`, `strip.proxy` | OK | [sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html), [Proxy manual](https://docs.blender.org/manual/en/latest/editors/video_sequencer/sequencer/sidebar/proxy.html) |
| 34 | Playback cache / prefetch | `use_cache_raw`, `use_cache_final`, `use_prefetch`, `cache_raw_size`/`cache_final_size` | OK | [SequenceEditor](https://docs.blender.org/api/current/bpy.types.SequenceEditor.html) |
| 35 | Timeline interchange (escape hatch) | OpenTimelineIO import/export (`.otio`), preserves channels/mute/lock + custom props for foreign metadata | OK | [OpenTimelineIO manual](https://docs.blender.org/manual/en/latest/video_editing/interchange/opentimelineio.html) |

35 rows, 13 marked NO/PARTIAL — each with evidence above.

### 1.1 Blender 5.x data-model cheat-sheet

```
scene.sequence_editor                 # SequenceEditor (create via scene.sequence_editor_create())
  .strips                             # StripsTopLevel, top-level only
     .new_movie(name, filepath, channel, frame_start, fit_method=, stream=)
     .new_sound(name, filepath, channel, frame_start, stream=)
     .new_image(name, filepath, channel, frame_start, fit_method=)
     .new_scene(name, scene, channel, frame_start)
     .new_meta(name, channel, frame_start)
     .new_effect(name, type, channel, frame_start, length=, input1=, input2=)
     .remove(strip)
  .strips_all                         # recursive, includes strips inside metas
  .meta_stack, .active_strip, .channels
  .use_prefetch / .use_cache_raw / .use_cache_final
strip                                 # base: MovieStrip, ImageStrip, SceneStrip, SoundStrip,
                                      #       MetaStrip, MaskStrip, MovieClipStrip, EffectStrip
  .left_handle / .right_handle        # was frame_final_start / frame_final_end (deprecated 5.1)
  .content_start / .content_end / .duration / .content_duration
  .channel (1..128), .mute, .lock, .select, .blend_type, .blend_alpha, .effect_fader
  .transform  -> StripTransform(offset_x/y, scale_x/y, rotation, origin, filter)
  .crop       -> StripCrop(min_x/min_y/max_x/max_y)
  .modifiers  -> StripModifiers.new(type=...) / .remove()
  .split() / .swap(other) / .move_to_meta(meta) / .strip_elem_from_frame(frame)
  .retiming_keys (5.x retiming/freeze-frame keys)
```

Consequences for Flow A:

- Adding a clip = one data-API call; no UI, no context override needed.
- Cutting = `strip.split()` at a frame, or `bpy.ops.sequencer.split(frame=...)` when a context exists.
- Deleting a range and closing the gap = `bpy.ops.sequencer.ripple_delete()` (operator, needs selection) — so in headless runs, either drive selection (`strip.select = True`) with a `temp_override`, or do the compaction yourself in Python by rewriting `left_handle`/`channel` of every later strip.
- Effect strips reference inputs by object (`input1`, `input2`), so transitions are data links, not implicit adjacency — a cut planner must set them explicitly ([StripsTopLevel](https://docs.blender.org/api/current/bpy.types.StripsTopLevel.html)).

### 1.2 Where each Flow A feature lands

| Flow A feature | Lands in | Not in Blender |
|---|---|---|
| hooks / cut pacing | markers + `strip.split()` + ripple | detection (PySceneDetect/Whisper) |
| b-roll selection | channel stacking + `blend_type` + adjustment strips | semantic search (external model) |
| color correction | strip modifiers (balance/curves/hue/white balance) + adjustment layer | `.cube` LUT, scopes |
| poppy SFX | `new_sound()` on upper channels, `volume` keyframes, `fades_add()` | SFX library (external) |
| music bed | `new_sound()` + `fades_add()` + manual duck keyframes | auto-ducking |
| captions | TextStrip per line (or subtitle_editor add-on) | animated captions |
| shortform 9:16 | second scene: `resolution_x/y` swapped + per-strip `transform.scale`/`crop` | auto-reframe framing logic |
| longform 16:9 | same timeline, native resolution | — |
| export | FFmpeg h264/aac, `render.render(animation=True)` | hardware encode |

---

## 2. Render pipeline

- **Enable:** `scene.render.use_sequencer = True` (default `True`) — "Process the render (and composited) result through the video sequence editor pipeline, if strips exist" ([RenderSettings](https://docs.blender.org/api/current/bpy.types.RenderSettings.html)). UI equivalent: Output ▸ Post Processing ▸ Pipeline ▸ Sequencer; Scene strips are rendered as part of the pipeline ([Post Processing manual](https://docs.blender.org/manual/en/latest/render/output/properties/post_processing.html)).
- **Command:** `bpy.ops.render.render(animation=True)` or headless `blender -b file.blend -a` (`-s/-e` for ranges, `-t` threads, args execute in order so `-a` goes last) ([Rendering From The Command Line](https://docs.blender.org/manual/en/latest/advanced/command_line/render.html)). No display needed — remote/SSH render documented.
- **FFmpeg output:** `render.image_settings.file_format='FFMPEG'`, `render.ffmpeg` → `format` (`MPEG4`, `MKV`, `WEBM`, `AVI`, `QUICKTIME`, …), `codec` (`H264`, `H265`, `AV1`, `PRORES`, `FFV1`, `DNXHD`, …), `audio_codec` (`AAC`, `OPUS`, `MP3`, `FLAC`, `PCM`, …), `constant_rate_factor` (`LOSSLESS`…`LOWEST`/`CUSTOM` CRF), `ffmpeg_preset` (`BEST/GOOD/REALTIME`), `gopsize`, `video_bitrate`, `audio_bitrate`, `audio_mixrate` ([FFmpegSettings](https://docs.blender.org/api/current/bpy.types.FFmpegSettings.html)). mp4/h264/aac is a 4-line config.
- **Hardware encoding: not exposed.** The `codec` enum has no NVENC/QSV/VAAPI entries (full enum listed in FFmpegSettings), and forum staff state Blender uses FFmpeg as a library but "no Blender dev has prioritized investigating adding these speed enhancements" ([forum.blender.org thread](https://forum.blender.org/t/video-sequencer-rendering-speed/14012)). Expect software x264 unless you re-encode externally.
- **Draft vs final:** proxies for editing-speed playback (Proxy manual, [link](https://docs.blender.org/manual/en/latest/editors/video_sequencer/sequencer/sidebar/proxy.html)); for output, `resolution_percentage`, CRF presets and `ffmpeg_preset` are the draft/final knobs — there is no named "draft preset" system.
- **Real speed numbers (community, not vendor):**
  - 500 frames of 4K source → 1080p: **~3–4 min** with Cycles/EEVEE default color management, **~2 min** with OpenGL viewport render, **~5 min** with non-default color management (Filmic + exposure/gamma) — [Blender Artists: VSE render performance](https://blenderartists.org/t/vse-render-performance/1099929). ≈ 2–8 fps.
  - C4K 2200 frames, plain clip, no effects: **14 min ≈ 2.6 fps** on a 6-core i7 — reporter notes CPU sits at ~16–21% utilisation ([forum.blender.org](https://forum.blender.org/t/video-sequencer-rendering-speed/14012)).
  - "The rendering of video is very slow in Blender. It's an unprioritized known issue" — color management suspected, profiling not prioritised (same thread).
  - "DaVinci Resolve rendered the video twice as fast as Blender VSE… Resolve uses the GPU, the VSE does not" ([Blender Artists](https://blenderartists.org/t/how-to-make-blender-3-x-vse-render-faster/1456224)).
- **Scaling workarounds:** spawn parallel background Blenders and stitch parts — [bpsrender / GDQuest multithreaded render](https://github.com/GDQuest/blender-sequencer-multithreaded-render) (`pip install bpsrender`), [sciactive/pulverize](https://github.com/sciactive/pulverize) (linked from the BA thread above).

**Practical read:** VSE render is a decode → color-manage → composite → encode pipeline on CPU. It is fine for 1080p shortform and for Flow B (short Blender-native renders); for bulk 4K longform it is slower than Resolve/ffmpeg, so plan an ffmpeg fast-path for simple concatenations.

---

## 3. Known limits / pain points

1. **No GPU acceleration in VSE** — decodes, color management and encode are CPU-side; staff/community confirm no NVENC integration ([forum](https://forum.blender.org/t/video-sequencer-rendering-speed/14012), [BA](https://blenderartists.org/t/how-to-make-blender-3-x-vse-render-faster/1456224)).
2. **No optical-flow retiming** — speed changes are frame duplication or frame crossfade only ([SpeedControlStrip](https://docs.blender.org/api/current/bpy.types.SpeedControlStrip.html), [Speed Control manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/strips/effects/speed_control.html)). Real slow-mo/retime needs ffmpeg `minterpolate` or Resolve.
3. **No automatic ducking / sidechain** — volume is per-strip animation only; users work around via Audacity or scripts ([BA ducking thread](https://blenderartists.org/t/audio-ducking-using-blender-vse-audacity/1128361), [blender-vse-audio-ducker](https://github.com/deifyed/blender-vse-audio-ducker)).
4. **No native `.cube` LUT application in the sequencer** — the OCIO `Look` route works in compositor/3D but not per-strip ([BA LUT thread](https://blenderartists.org/t/apply-lut-to-movie-strips-in-vse/1464553)); add-ons exist but are third-party ([LUT exporter](https://extensions.blender.org/add-ons/blender-lut-exporter/)).
5. **Grading depth vs Resolve** — you get balance/curves/hue/white-balance/tonemap + 5.x creative modifiers and node-group-based compositor modifiers ([Strip Modifiers manual](https://docs.blender.org/manual/en/latest/video_editing/edit/montage/modifiers/index.html)), but no scopes documented in the VSE, no node grading per clip by default beyond the Compositor modifier, and no timeline-wide HDR grading workflow.
6. **Text is static** — TextStrip is a simple title/caption primitive ([TextStrip](https://docs.blender.org/api/current/bpy.types.TextStrip.html)); no per-character animation, no caption auto-layout. Burned-in captions must be generated as many short strips (or rendered via a 3D scene strip).
7. **No analysis built in** — no silence detection, no scene detection, no transcript view, no text-based editing. Detection has been DIY since 2008 ([BA scene-detection script thread](https://blenderartists.org/t/automatic-scene-detection-in-sequencer/421946)).
8. **API churn** — 5.x rename (`Sequence`→`Strip`, `frame_final_*`→`left_handle/right_handle`, `sequences`→`strips`) plus deprecations slated for 6.0 ([MovieStrip](https://docs.blender.org/api/current/bpy.types.MovieStrip.html)). Online snippets pre-2025 will throw.
9. **Context-sensitive operators** — many `bpy.ops.sequencer.*` calls assume a sequencer context (active strip, preview area). In `-b` headless runs prefer data API (`strips.new_*`, `strip.split()`) over operators where possible ([sequencer ops](https://docs.blender.org/api/current/bpy.ops.sequencer.html) — operator list shows selection-dependent ops like `split`, `ripple_delete`, `meta_make`).
10. **Gaps vs Descript/Premiere for auto-editing:** no transcript timeline, no filler-word removal, no multicam audio roles/track-based dialogue isolation, no auto-captions with timing, no proxy-based review/annotations. Those stay outside Blender.

---

## 4. Analysis-tooling wiring (how cuts get decided)

Blender is the **assembly + render** stage; detection runs outside and feeds markers/strips:

- **Scene detection:** [PySceneDetect](https://github.com/Breakthrough/PySceneDetect) (v0.7.4, Dec 2026; `pip install scenedetect`, requires ffmpeg/mkvmerge for splitting — [README](https://github.com/Breakthrough/PySceneDetect)) → cut list → `strip.split(frame=...)` or markers. Native-in-Blender alternatives are old PIL scripts that read proxy images ([BA thread](https://blenderartists.org/t/automatic-scene-detection-in-sequencer/421946)) — in practice you decode frames once externally, not through `Image.pixels`.
- **Silence detection:** `ffmpeg -af silencedetect` ([ffmpeg-filters §silencedetect](https://ffmpeg.org/ffmpeg-filters.html#silencedetect)) → silence intervals → delete/ripple or mark. Equivalent Python: `pydub`/`librosa` over an extracted WAV.
- **Transcripts:** Whisper-based tools already do silence + filler removal + static-frame removal and then hand off to ffmpeg ([benpiper/auto-video-editor](https://github.com/benpiper/auto-video-editor) README). Blender-side precedent for subtitles: [tin2tin/subtitle_editor](https://github.com/tin2tin/subtitle_editor) add-on generates TextStrips from subtitle files — so the wiring pattern is *external analysis → EDL/markers/subtitle file → Blender*.
- **Frame access inside Blender** is possible (`bpy.ops.render.render()` of a single frame, `scene.frame_set`, `Image.pixels`) but it re-runs color management per frame and is the slow path; the community benchmark above shows why analysis should not live inside the render loop.
- **Timeline as data:** OpenTimelineIO import/export means an external editor (or your cut planner) can emit `.otio` instead of driving bpy directly ([OpenTimelineIO manual](https://docs.blender.org/manual/en/latest/video_editing/interchange/opentimelineio.html)).

---

## 5. Prior art

- **[blender-auto-cutter](https://github.com/evanthemann/blender-auto-cutter)** — marker-based automated cutting: Python script loops marker pairs → splits, deletes, ripple deletes; tested on Blender 4.x, pairs with Power Sequencer.
- **[blender_auto_ve](https://github.com/srineeey/blender_auto_ve)** — "scripts to leverage blender's python API for automatic video editing": keeps interesting sections, time-warps boring ones between markers, glues gaps automatically.
- **[GDQuest/blender-power-sequencer](https://github.com/GDQuest/blender-power-sequencer)** — the reference VSE scripting add-on (bundled in Blender 2.81+); README states repo is **unmaintained** and works only to Blender 3, extension version to 4, "not Blender 5 at the time of writing". Expect API breakage.
- **[bpsrender](https://github.com/GDQuest/blender-sequencer-multithreaded-render)** and **pulverize** — multiprocess background VSE rendering (the standard answer to slow VSE exports).
- **[BlenderMCP-VSE](https://github.com/anan0110692/blender-mcp-vse)** — fork of [ahujasid/blender-mcp](https://github.com/ahujasid/blender-mcp) adding **30+ VSE tools** over MCP: add/move/trim/cut/duplicate/delete strips, crossfade/wipe transitions, volume/pan, speed control, adjustment layers, meta strips, render settings + animation render. Direct proof that the MCP-driving-Blender-VSE architecture in Flow A is already prototyped.
- **[skills.rest: blender-vse-pipeline](https://skills.rest/skill/blender-vse-pipeline)** (github.com/tusosos/manus-knowledge-base, updated Apr 2026) — an agent skill that automates VSE timeline setup + headless render from Python; i.e. competitors/prior art already publish this as a skill.
- **[subtitle_editor](https://github.com/tin2tin/subtitle_editor)** — subtitles → TextStrips, the established caption path.
- **Community scene-detection scripts** date back to 2008 ([BA](https://blenderartists.org/t/automatic-scene-detection-in-sequencer/421946)) — nobody has shipped a maintained all-in-one auto-editor add-on; the space is scripts + forks.

---

## 6. Takeaways for Flow A design

1. **Blender VSE can own assembly, grading, titles, audio levels and export — verified end-to-end.** Strip creation, razor/split/ripple, meta nesting, speed ramps, freeze frames, adjustment layers, modifier-based grading (including node-group compositor modifiers), safe-area preview, FFmpeg h264/aac output and headless `-b -a` rendering are all first-class ([capability table](#1-capability-inventory)). Design Flow A as: *external analysis → EDL/markers/OTIO → `sequence_editor.strips` population → `bpy.ops.render.render(animation=True)`*.
2. **Keep ffmpeg alongside Blender, not replaced by it.** Four jobs stay outside: (a) silence/scene detection (`silencedetect`, PySceneDetect), (b) optical-flow retime and any heavy transcode, (c) hardware-accelerated final encode (Blender exposes no NVENC/QSV — re-encode or fast-concat with ffmpeg when the timeline is simple cuts), (d) `.cube` LUT application. Blender is the compositor of record, not the decoder/encoder of record — this also sidesteps the documented "video rendering is a slow unprioritized known issue" ([forum](https://forum.blender.org/t/video-sequencer-rendering-speed/14012)).
3. **Budget render throughput honestly.** Expect ~2–8 fps at 1080p output from community benchmarks, worse at 4K, with no GPU path ([BA](https://blenderartists.org/t/vse-render-performance/1099929)). For shortform (≤60 s) this is seconds-to-minutes — fine. For longform 4K, either render at 1080p and upscale-free master, or shard across parallel `blender -b` processes via [bpsrender](https://github.com/GDQuest/blender-sequencer-multithreaded-render).
4. **Write Flow A against the Blender 5.x API only.** Use `scene.sequence_editor.strips.new_*()`, `strip.left_handle/right_handle`, `strip.modifiers.new()`, `strip.retiming_keys`; never `sequences.new_*` or `frame_final_start` (deprecated 5.1, removed 6.0 — [MovieStrip](https://docs.blender.org/api/current/bpy.types.MovieStrip.html)). Pin the Blender version in the skill and test operators headless: selection-dependent ops (`split`, `ripple_delete`, `meta_make`) need a sequencer context, so prefer the data API in `-b` runs.
5. **Split the "smart" layer out of Blender.** Cut decisions (silence, scene change, filler words, pacing) come from PySceneDetect/ffmpeg/Whisper and arrive as markers or an `.otio` ([OpenTimelineIO](https://docs.blender.org/manual/en/latest/video_editing/interchange/opentimelineio.html)); captions arrive as a subtitle file turned into TextStrips ([subtitle_editor](https://github.com/tin2tin/subtitle_editor)); ducking is manual keyframes or a small script ([blender-vse-audio-ducker](https://github.com/deifyed/blender-vse-audio-ducker)). That division matches the prior art (blender-auto-cutter, blender_auto_ve, BlenderMCP-VSE) and keeps Blender doing what it is demonstrably good at: deterministic, scriptable assembly plus render.

### Source index (distinct URLs cited)

1. https://docs.blender.org/manual/en/latest/ (Blender 5.3 manual TOC — `editors/video_sequencer`, `video_editing`, `render/output`, `advanced/command_line`)
2. https://docs.blender.org/api/current/bpy.ops.sequencer.html
3. https://docs.blender.org/api/current/bpy.types.SequenceEditor.html
4. https://docs.blender.org/api/current/bpy.types.Strip.html
5. https://docs.blender.org/api/current/bpy.types.MovieStrip.html
6. https://docs.blender.org/api/current/bpy.types.StripsTopLevel.html
7. https://docs.blender.org/api/current/bpy.types.StripModifier.html
8. https://docs.blender.org/api/current/bpy.types.SpeedControlStrip.html
9. https://docs.blender.org/api/current/bpy.types.SoundStrip.html
10. https://docs.blender.org/api/current/bpy.types.TextStrip.html
11. https://docs.blender.org/api/current/bpy.types.StripTransform.html
12. https://docs.blender.org/api/current/bpy.types.StripCrop.html
13. https://docs.blender.org/api/current/bpy.types.TimelineMarker.html
14. https://docs.blender.org/api/current/bpy.types.FFmpegSettings.html
15. https://docs.blender.org/api/current/bpy.types.RenderSettings.html
16. https://docs.blender.org/api/current/genindex.html (no LUT class)
17. https://docs.blender.org/manual/en/latest/video_editing/edit/montage/editing.html
18. https://docs.blender.org/manual/en/latest/video_editing/edit/montage/strips/strip_properties.html
19. https://docs.blender.org/manual/en/latest/video_editing/edit/montage/modifiers/index.html
20. https://docs.blender.org/manual/en/latest/video_editing/edit/montage/strips/effects/speed_control.html
21. https://docs.blender.org/manual/en/latest/video_editing/interchange/opentimelineio.html
22. https://docs.blender.org/manual/en/latest/editors/video_sequencer/preview/display/overlays.html
23. https://docs.blender.org/manual/en/latest/editors/video_sequencer/sequencer/sidebar/proxy.html
24. https://docs.blender.org/manual/en/latest/render/output/properties/post_processing.html
25. https://docs.blender.org/manual/en/latest/render/output/audio/introduction.html
26. https://docs.blender.org/manual/en/latest/advanced/command_line/render.html
27. https://docs.blender.org/manual/en/latest/compositing/types/utilities/retime.html
28. https://forum.blender.org/t/video-sequencer-rendering-speed/14012
29. https://blenderartists.org/t/vse-render-performance/1099929
30. https://blenderartists.org/t/how-to-make-blender-3-x-vse-render-faster/1456224
31. https://blenderartists.org/t/apply-lut-to-movie-strips-in-vse/1464553
32. https://blenderartists.org/t/audio-ducking-using-blender-vse-audacity/1128361
33. https://blenderartists.org/t/automatic-scene-detection-in-sequencer/421946
34. https://github.com/evanthemann/blender-auto-cutter
35. https://github.com/srineeey/blender_auto_ve
36. https://github.com/GDQuest/blender-power-sequencer
37. https://github.com/GDQuest/blender-sequencer-multithreaded-render
38. https://github.com/anan0110692/blender-mcp-vse
39. https://github.com/ahujasid/blender-mcp
40. https://github.com/Breakthrough/PySceneDetect
41. https://github.com/benpiper/auto-video-editor
42. https://github.com/deifyed/blender-vse-audio-ducker
43. https://github.com/tin2tin/subtitle_editor
44. https://skills.rest/skill/blender-vse-pipeline
45. https://ffmpeg.org/ffmpeg-filters.html#silencedetect
46. https://extensions.blender.org/add-ons/blender-lut-exporter/
