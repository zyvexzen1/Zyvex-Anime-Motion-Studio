---
name: zyvex-2d-anime-pipeline
description: "Production pipeline for original 2D anime: frame-by-frame animation, cut-out/rig animation, hybrid motion, character continuity, storyboards, timing, compositing, audio sync, and TikTok/YouTube exports. Use as the specialist pipeline inside Zyvex Anime Motion Studio."
---

# Zyvex 2D Anime Pipeline

## Purpose

Create original 2D anime episodes with consistent characters and genuinely animated movement. This is the specialist production workflow for Zyvex Anime Motion Studio.

The supplied reference skills are separate projects with different visual goals. Combine their useful production practices, not their incompatible character designs or engine code. Do not claim that a workflow reference is itself a working anime renderer.

## 1. Choose the animation method per shot

Use a hybrid pipeline:

- **Frame-by-frame:** key action, expressive faces, effects, fast movement, complex acting, and shots where hand-drawn motion matters.
- **2D cut-out / rig animation:** reusable dialogue poses, walk cycles, simple body movement, and repeatable actions using separated character parts.
- **2D compositing / motion graphics:** backgrounds, parallax, camera moves, titles, maps, diagrams, particles, and transitions.
- **Animatic / motion comic:** only as a clearly labeled preview or fallback. Do not present it as fully animated character performance.

A single episode may combine these methods, but each shot must state which method it uses.

## 2. Reference skill integration map

Use these uploaded references as independent workflow references:

| Reference | Useful contribution | Boundary |
|---|---|---|
| Stickman Edukasi Chand Eze V2 | Frame-based rendering workflow, voice timing, scene JSON, preview frames, QC checklist | Its stickman character renderer is not an anime character rig. Do not label stickman output as anime. |
| Animasi Flip Kertas Chand Eze | Cut-out staging, layered paper props, scene changes, phrase-timed captions, sound cues | Use as an optional paper-theatre visual treatment, not as the default anime character style. |
| Oraurus-Yann | Example of a deterministic scene JSON, character parameters, camera directions, and headless frame rendering | It is a blocky 3D toon engine, not 2D anime. Keep its archive and engine separate and unchanged; its license prohibits sale, rental, sublicensing, and paid bundling. |
| Graphic Map Animation | Camera pan/zoom, timed labels, scene data, map/background animation, audio-synced explainer structure | It is a map explainer engine, not an anime renderer. Its license forbids modifying or repackaging its master archive. Use only as a separate, unmodified optional tool. |
| Toi Style Indonesia | Shot timing, directing notes, continuity discipline, camera coverage, sound planning, and character-sheet workflow | Its bundled engine and locked Kobi design are 3D-specific and must not replace the user's original anime cast. Do not copy its fixed character design into this project. |

Do not merge, edit, or redistribute third-party engine source files unless their license clearly permits it. Keep each reference archive intact. The integration here is a workflow router and production specification, not a repackaging of those engines.

## 3. Character preparation

Before animation, create an approved character package:

1. Front, side, and back turnaround.
2. Neutral, speaking, happy, worried, surprised, angry, and determined expressions as needed.
3. Mouth-shape sheet for dialogue and lip-sync.
4. Main poses: idle, walk, run, jump, land, turn, reach, and power activation as needed.
5. Separate layers for hair, head, eyes, mouth, torso, upper/lower arms, hands, upper/lower legs, shoes, clothing, accessories, and effects.
6. A naming and version convention so the same character remains visually consistent.

Do not redesign approved characters. If a required design detail is missing, ask one focused question or label a proposal before treating it as canon.

## 4. Shot and animation specification

Every shot must record:

- Shot ID, scene ID, start time, end time, and frame rate.
- Aspect-ratio framing: 9:16 and/or 16:9.
- Background and foreground layers.
- Characters, approved designs, poses, and screen positions.
- Animation method: frame-by-frame, rig/cut-out, compositing, or animatic.
- Key poses, in-betweens, holds, easing, and animation cycles.
- Facial expression, eye direction, mouth shapes, and lip-sync timing.
- Camera size, angle, pan, tilt, zoom, and parallax.
- Effects layers and compositing order.
- Dialogue, voice-over, music, and sound-effect cues.

Use an exposure-sheet style timeline for frame-by-frame shots. Specify held drawings and mouth changes rather than saying only "animate the character."

## 5. Backgrounds, camera, and effects

- Build backgrounds as separate depth layers for parallax.
- Keep character silhouettes and important action readable.
- Use camera movement to support story information, not as decoration.
- Keep magic, energy, smoke, impact, glow, and particles on separate effect layers.
- Design alternate safe framing for vertical and horizontal delivery; never stretch a 9:16 image into 16:9.
- Map-style camera moves and labels may be used for an explanatory insert, but they do not replace character animation.

## 6. Audio and timing

- Preserve the approved dialogue and voice-over.
- Align dialogue, mouth shapes, captions, and sound cues to a shared timeline.
- Estimate timing only when word-level timestamps are unavailable; disclose that it is an estimate.
- Do not cut or speed up the user's voice recording without permission.
- Use original or properly licensed music and effects.

## 7. Render and quality control

The renderer must be selected based on the actual available environment. Do not assume that Python, Node.js, Chromium, FFmpeg, a GPU, or a 2D rigging application is installed.

Before a full render:
1. Render representative stills and a short motion test.
2. Inspect character consistency, line quality, limb pivots, clipping, layer order, and camera framing.
3. Check that motion is real: limbs, hair, clothing, face, or effects should change over time where the shot calls for it.
4. Check dialogue and sound timing.
5. Fix errors before rendering the full episode.

After rendering:
- Confirm that the MP4 exists and is readable.
- Verify resolution, frame rate, duration, and audio.
- Inspect a contact sheet and several motion intervals.
- Report what was actually tested. Never claim success based only on a command being written.

## 8. Delivery formats

Default presets:
- TikTok / YouTube Shorts: 1080 × 1920, 9:16.
- YouTube landscape: 1920 × 1080, 16:9.
- Default frame rate: 24 fps for a traditional anime cadence or 30 fps when requested or required by the selected renderer.

Use the same approved designs and story, but create separate framing and camera layouts for vertical and horizontal exports.

## 9. Honest capability statement

This pipeline defines how to plan and direct 2D anime production. It does not magically supply a full anime renderer. FFmpeg can assemble rendered frames and audio; it does not create character drawings, rigging, or in-between animation by itself.

If the active environment lacks a suitable 2D animation engine, deliver the script, model sheets, storyboard, exposure sheets, asset plan, and a clearly labeled animatic plan. Do not claim a finished animated episode until an actual video has been rendered and checked.
