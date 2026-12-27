---
name: zyvex-anime-production-toolkit
description: "All-in-one toolkit for creating, improving, validating, and packaging AI agent skills, with a specialist 2D anime production workflow. Use when building a reusable skill or planning original 2D anime for TikTok and YouTube."
---

# Zyvex Anime Production Toolkit

This is the combined skill pack. It intentionally excludes the repository's separate main `SKILL.md`. It combines the reusable skill-authoring workflow with the specialist 2D anime production workflow and compatible production practices from the five supplied references.

## Part A — 360 Skill Maker

### A1. Define a skill
For every new skill, define:
- lowercase kebab-case name;
- one-sentence purpose and activation triggers;
- intended runtime (Claude Skills, Claude Code, or another agent);
- inputs, outputs, dependencies, and limitations.

Keep each skill focused on one coherent job. Do not claim universal or autonomous capabilities.

### A2. Create the skill structure
Use a portable Agent Skills layout:

```text
skill-name/
  SKILL.md
  scripts/       # optional executable helpers
  references/    # optional detailed documentation
  templates/     # optional reusable templates
  assets/        # optional static assets
```

Keep the main `SKILL.md` concise and link supporting files by relative paths. Only create folders that are needed.

### A3. Write and validate SKILL.md
Include YAML frontmatter with `name` and `description`, trigger conditions, inputs, outputs, numbered workflow, quality checks, error handling, and safety/privacy boundaries.

Validate:
- frontmatter exists and contains required fields;
- name uses lowercase kebab-case and matches the folder;
- description explains purpose and activation triggers;
- referenced files exist;
- commands and paths are documented;
- there are no secrets or unsupported capability claims;
- the skill is narrow enough to activate reliably.

Run available checks. If a runtime is unavailable, say that the check was not run.

### A4. Scripts and dependencies
- Use scripts only when they improve repeatability.
- Prefer standard libraries and small dependency sets.
- For Node.js projects, declare scripts and dependencies in `package.json`.
- Pin versions when reproducibility requires it.
- Validate file paths and arguments; never execute arbitrary user text as shell code.
- Return useful errors and non-zero exit codes on failure.

### A5. Package and deliver
- Include only the files required by the selected skill.
- Keep unrelated project files outside the skill folder.
- Provide installation instructions for the target runtime.
- Create a ZIP only when a packaging tool is available; inspect the archive before calling it ready.
- Report skill name, files, dependencies, validation, package status, and limitations.
- Never claim compatibility, installation, tests, or packaging unless verified.

## Part B — 2D Anime Production Pipeline

### B1. Choose the animation method per shot
Use a hybrid 2D workflow:

- **Frame-by-frame:** expressive acting, key action, complex movement, detailed faces, and effects.
- **2D cut-out / rigging:** reusable dialogue poses, walk cycles, and repeatable movement using separated character parts.
- **2D compositing:** layered backgrounds, parallax, camera moves, particles, titles, and effects.
- **Animatic / motion comic:** preview or fallback only. Never call a still-image slideshow fully animated character performance.

Each shot must state which method it uses.

### B2. Prepare character assets
Create approved:
1. Front, side, and back turnaround.
2. Expression sheet.
3. Mouth-shape sheet for dialogue and lip-sync.
4. Main action poses and animation cycles.
5. Separate layers for hair, head, eyes, mouth, torso, arms, hands, legs, shoes, clothing, accessories, and effects.
6. Stable filenames and version identifiers.

Preserve the user's approved character canon. Do not silently alter age, appearance, abilities, or design details. Label unapproved ideas as proposals.

### B3. Plan the episode
Create:
- a timed script with a clear hook and ending;
- scene and shot list;
- dialogue and speaker labels;
- visual action and expression notes;
- camera direction and transitions;
- sound, music, and voice cues;
- an asset checklist.

For every shot record shot ID, start/end time, frame rate, aspect ratio, background, foreground, characters, pose, animation method, key poses, in-betweens, holds, easing, mouth shapes, camera motion, effects, and audio cues.

Use an exposure-sheet timeline for frame-by-frame shots. Specify what changes on screen; do not write only "make it cinematic."

### B4. Backgrounds, camera, and effects
- Separate background depth layers for parallax.
- Keep character silhouettes and key action readable.
- Use camera motion to support story information.
- Keep magic, energy, smoke, impact, glow, and particles on separate layers.
- Prepare separate 9:16 and 16:9 framing; never stretch one aspect ratio into the other.
- Map-style animated labels may be used for an explainer insert, not as a substitute for character animation.

### B5. Audio and timing
- Align dialogue, mouth shapes, captions, and sound cues to a shared timeline.
- Mark estimated timing as estimated when word-level timestamps are unavailable.
- Do not alter or speed up user-provided voice recordings without permission.
- Use original or properly licensed music and effects.

### B6. Rendering and quality control
Inspect the actual environment before choosing a renderer. Do not assume a GPU, FFmpeg, Python, Node.js, browser, or rigging application is installed.

Before full rendering:
1. Render representative stills and a short motion test.
2. Inspect character consistency, line quality, limb pivots, clipping, layer order, and framing.
3. Verify real character movement in the shots that require it.
4. Check dialogue and sound timing.
5. Fix issues before rendering the complete episode.

After rendering, verify that the MP4 exists, opens, has the intended resolution/frame rate/duration, and contains synchronized audio when expected. Inspect multiple points in the video and report what was actually checked.

### B7. Output presets
- TikTok / YouTube Shorts: 1080 × 1920, 9:16.
- YouTube landscape: 1920 × 1080, 16:9.
- Use 24 fps for a traditional anime cadence or 30 fps when requested or required by the renderer.

### B8. Honest rendering limits
FFmpeg assembles rendered frames and audio. It does not draw characters, create rigs, or generate in-between animation by itself. A real 2D animation renderer is still required for finished character animation.

If the environment lacks a suitable renderer, deliver scripts, model-sheet specifications, storyboards, exposure sheets, asset plans, and a clearly labeled animatic plan. Never claim a finished episode before an actual render is checked.

## Part C — Supplied reference skill integration

Treat the five supplied files as references for compatible production practices, not as a single shared engine:

| Reference | Reusable workflow ideas | Keep separate |
|---|---|---|
| Stickman Edukasi Chand Eze V2 | Frame timing, scene data, voice timing, previews, quality checks | Stickman renderer and character design |
| Animasi Flip Kertas Chand Eze | Cut-out staging, layered props, scene changes, captions, sound cues | Paper-theatre look when it conflicts with anime style |
| Oraurus-Yann | Deterministic scene data, character parameters, camera direction, scripted rendering | Its blocky 3D engine; license restrictions prohibit sale, rental, sublicensing, and paid bundling |
| Graphic Map Animation | Camera pan/zoom, timed labels, map/background animation, audio-synced explainer structure | Its master archive; license prohibits modifying or repackaging it |
| Toi Style Indonesia | Shot timing, directing notes, continuity, camera coverage, sound planning, character-sheet workflow | Its 3D engine and locked Kobi character design |

Do not copy, merge, modify, or redistribute third-party source code, assets, or master archives unless their licenses clearly permit it. This combined skill contains workflow guidance only; it does not bundle those external engines.

## Part D — Project commands

The repository-level `package.json` provides commands for:
- validating the skill files;
- checking the project;
- rendering prepared numbered frames to vertical or horizontal MP4;
- packaging this combined skill folder when the system `zip` utility is available.

The render helper requires prepared frames named `frame_0001.png`, `frame_0002.png`, and so on, plus FFmpeg. The package command requires `zip`. Neither command creates animation artwork from text by itself.

## Response and reporting rules

When asked to build a skill, report its purpose, files, dependencies, validation results, and packaging status.

When asked to produce an anime episode, present the concept, timed script, storyboard, asset list, and production plan. Obtain approval before full production when the user requests review first.

Always distinguish planned, generated, rendered, and verified outputs.
