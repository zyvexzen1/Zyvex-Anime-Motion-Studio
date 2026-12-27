# Zyvex Anime Motion Studio

A Claude Skill workspace for planning original 2D anime episodes and assembling video deliverables, plus a reusable skill-authoring toolkit.

**Developer:** Zyvex

## Included skills

- `SKILL.md` — Main Zyvex Anime Motion Studio skill.
- `skills/zyvex-2d-anime-pipeline/SKILL.md` — Integrated 2D anime workflow combining compatible production practices from the supplied references.
- `skills/skill-360-maker/SKILL.md` — Zyvex 360 Skill Maker: design, improve, validate, and package reusable agent skills.

## What was integrated

The five supplied references were reviewed and mapped by capability:

- **Stickman Edukasi Chand Eze V2:** frame timing, JSON scenes, preview rendering, voice alignment, and QC workflow.
- **Animasi Flip Kertas Chand Eze:** cut-out staging, layered props, transitions, phrase-timed captions, and sound cues.
- **Oraurus-Yann:** deterministic scene data, character parameters, camera directions, and scripted rendering concepts; it remains a separate 3D toon engine.
- **Graphic Map Animation:** animated camera moves, timed labels, map/background composition, and audio-synced scene planning; it remains a separate map engine.
- **Toi Style Indonesia:** shot direction, camera coverage, continuity, sound planning, and character-sheet workflow; its fixed 3D character style is not used for the anime cast.

The integration combines production workflow ideas, not third-party engine source code or assets. The supplied Graphic Map Animation license specifically prohibits modifying or repackaging its master archive. Oraurus-Yann also prohibits sale, rental, sublicensing, and paid bundling. Keep those archives intact and separate. Toi's locked Kobi design is not part of this anime project.

## Important capability note

The five references do **not** provide a complete 2D anime frame-by-frame plus rigging engine. They provide useful production workflows and several distinct renderers, including 3D and infographic renderers. The new 2D anime pipeline therefore defines the workflow and shot specification; a compatible 2D renderer/rigging tool is still needed for genuine character animation.

## Features

- Episode concepts, scripts, dialogue, and shot-by-shot storyboards.
- Character and world continuity tracking.
- 2D frame-by-frame, cut-out/rigging, and hybrid animation planning.
- Expression sheets, mouth charts, key poses, in-betweens, and timing.
- Camera direction, parallax, compositing, transitions, and audio sync.
- Export presets for TikTok/Shorts (9:16) and YouTube (16:9).
- FFmpeg helper for assembling numbered image frames with optional audio.
- Skill authoring workflow with structure validation.

## Repository structure

- `SKILL.md` — Main animation skill.
- `skills/zyvex-2d-anime-pipeline/SKILL.md` — Specialist 2D anime production pipeline.
- `skills/skill-360-maker/SKILL.md` — Skill creator and quality workflow.
- `templates/episode-template.md` — Reusable episode planning template.
- `scripts/render_video.sh` — FFmpeg frame-sequence render helper.
- `scripts/validate_skill.mjs` — Basic frontmatter and structure checker.
- `package.json` — Project metadata and npm scripts.

## Check the skills

Requires Node.js 18 or newer:

```bash
npm run check
```

## Install in Claude

1. Download or clone this repository.
2. For the main animation skill, use the repository root folder containing `SKILL.md`.
3. For the specialist 2D anime pipeline, use the `skills/zyvex-2d-anime-pipeline` folder.
4. For the 360 Skill Maker, use the `skills/skill-360-maker` folder.
5. Package the selected skill folder as a ZIP if Claude's Skills interface requests a ZIP upload.
6. Upload it through the Skills interface, if available on your account.

## Video rendering

Requires FFmpeg installed and available on PATH. Source frames must already exist and be named sequentially, such as `frame_0001.png`.

Vertical TikTok/Shorts:

```bash
bash scripts/render_video.sh ./frames ./output/episode.mp4 30 1080x1920 ./audio.wav
```

Horizontal YouTube:

```bash
bash scripts/render_video.sh ./frames ./output/episode-youtube.mp4 30 1920x1080 ./audio.wav
```

The helper assembles existing frames; it does not generate character animation by itself. A render is only considered complete after the output file is created and checked.

## Limitations

- The skills provide instructions and workflows; they do not grant Claude tools or execution permissions that are unavailable in the active environment.
- A real 2D animation renderer/rigging engine is still needed for fully animated anime characters.
- Video rendering requires FFmpeg and prepared source frames.
- The included validator checks basic skill structure; it is not a complete Claude platform compatibility test.

## License

No open-source license has been selected for original repository files. Third-party reference projects retain their own licenses and restrictions.
