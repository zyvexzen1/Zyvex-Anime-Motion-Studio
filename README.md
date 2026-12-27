# Zyvex Anime Motion Studio

A Claude Skill workspace for planning original 2D anime episodes and assembling video deliverables, plus a reusable skill-authoring toolkit.

**Developer:** Zyvex

## Included skills

- `SKILL.md` — Zyvex Anime Motion Studio: scripts, storyboards, character continuity, shot planning, and FFmpeg-based frame assembly.
- `skills/skill-360-maker/SKILL.md` — Zyvex 360 Skill Maker: design, improve, validate, and package reusable agent skills.

## Features

- Episode concepts, scripts, dialogue, and shot-by-shot storyboards.
- Character and world continuity tracking.
- 2D scene planning, camera direction, transitions, and timing.
- Asset and audio organization.
- FFmpeg helper for assembling numbered image frames with optional audio.
- Export presets for TikTok/Shorts (9:16) and YouTube (16:9).
- Skill authoring workflow with structure validation.

## Repository structure

- `SKILL.md` — main animation skill.
- `skills/skill-360-maker/SKILL.md` — skill creator and quality workflow.
- `templates/episode-template.md` — reusable episode planning template.
- `scripts/render_video.sh` — FFmpeg frame-sequence render helper.
- `scripts/validate_skill.mjs` — basic frontmatter and structure checker.
- `package.json` — project metadata and npm scripts.

## Check the skills

Requires Node.js 18 or newer:

```bash
npm run check
```

## Install in Claude

1. Download or clone this repository.
2. For the animation skill, use the repository root folder containing `SKILL.md`.
3. For the 360 Skill Maker, use the `skills/skill-360-maker` folder.
4. Package the selected skill folder as a ZIP if Claude's Skills interface requests a ZIP upload.
5. Upload it through the Skills interface, if available on your account.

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
- Video rendering requires FFmpeg and prepared source frames.
- The included validator checks basic skill structure; it is not a complete Claude platform compatibility test.

## License

No open-source license has been selected. All rights remain with the repository owner.
