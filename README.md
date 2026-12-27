# Zyvex Anime Motion Studio

A Claude Skill for planning and assembling original 2D anime episodes, from script and storyboard through an FFmpeg-based MP4 export workflow.

**Developer:** Zyvex  
**Primary use:** original 2D anime for TikTok and YouTube  
**Formats:** TikTok/Shorts 9:16 and YouTube 16:9

## Features

- Episode concepts, scripts, dialogue, and shot-by-shot storyboards.
- Character and world continuity tracking.
- 2D scene planning, camera direction, transitions, and timing.
- Asset and audio organization.
- Animatic and image-sequence assembly with FFmpeg when FFmpeg is installed.
- Export presets for vertical and horizontal video.
- Render validation checklist and troubleshooting.

## Repository structure

- `SKILL.md` — main Claude Skill instructions.
- `templates/episode-template.md` — reusable episode planning template.
- `scripts/render_video.sh` — FFmpeg helper for assembling numbered frames and optional audio.

## Install in Claude

1. Download or clone this repository.
2. Keep the repository files together.
3. Package the skill folder as a ZIP if your Claude interface requests a ZIP skill upload.
4. Upload the package through Claude's Skills interface, if available on your account.
5. Open a new chat and ask Claude to plan an episode or prepare a render.

Claude's ability to execute rendering depends on the environment and tools available in that session. The skill can prepare commands and assets, but it cannot guarantee that a video has rendered unless the render command actually runs and the output file is verified.

## Rendering requirements

- FFmpeg installed and available on PATH.
- A folder of consistently sized image frames, named sequentially (for example, `frame_0001.png`).
- Optional audio file such as `audio.wav`.
- Sufficient disk space for source frames and output video.

Example:

```bash
bash scripts/render_video.sh ./frames ./output/episode.mp4 30 1080x1920 ./audio.wav
```

For a horizontal YouTube export:

```bash
bash scripts/render_video.sh ./frames ./output/episode-youtube.mp4 30 1920x1080 ./audio.wav
```

The script scales and pads frames to the selected output size. It does not create character animation from scratch; animation frames or source images must already exist.

## Project principles

- Preserve approved character designs, ages, abilities, and story facts.
- Ask for approval of the script and storyboard before production when the user requests review.
- Do not silently change established character details.
- Do not claim a file, render, or export exists until it has been created and checked.
- Use original characters, designs, music, and other assets, or assets the user has permission to use.

## License

No license has been selected yet. All rights remain with the repository owner unless a license is added.
