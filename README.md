# Zyvex Anime Motion Studio

A Claude Skill workspace for original 2D anime production, reusable skill authoring, and video assembly utilities.

**Developer:** Zyvex

## Skill folders

- `SKILL.md` — Main animation skill (kept separate).
- `skills/zyvex-anime-production-toolkit/SKILL.md` — Combined Skill Pack: 360 Skill Maker + 2D Anime Pipeline + compatible production workflow ideas from the five uploaded references. This is the standalone combined skill and does not include the main skill.
- `skills/skill-360-maker/SKILL.md` — Standalone 360 Skill Maker.
- `skills/zyvex-2d-anime-pipeline/SKILL.md` — Standalone specialist 2D anime pipeline.

## Package commands

Requires Node.js 18 or newer. The ZIP commands also require the system `zip` utility.

```bash
npm run check
npm run package:skill
npm run package:all
```

- `npm run package:skill` creates `dist/zyvex-anime-production-toolkit.zip` containing only the combined skill folder (excluding the main skill).
- `npm run package:all` creates `dist/zyvex-anime-motion-studio-project.zip` containing the whole project, including the separate main skill.

## Video rendering

Requires FFmpeg and prepared sequential frames named `frame_0001.png`, `frame_0002.png`, and so on.

```bash
npm run render:vertical
npm run render:youtube
```

The helper assembles existing frames and optional audio; it does not draw characters or create rigged/frame-by-frame animation by itself. Use `scripts/render_video.sh` directly when you need to pass an audio file or custom output settings.

## Reference integration boundaries

The combined pack reuses workflow ideas from Stickman Edukasi, Flip Kertas, Oraurus-Yann, Graphic Map Animation, and Toi Style Indonesia. It does not bundle their engines, character designs, or master archives. Some references are 3D or map-explainer projects rather than 2D anime tools. Their license restrictions remain in force; in particular, Graphic Map Animation's master archive must not be modified or repackaged.

## Validation and limitations

- `npm run check` checks frontmatter and minimum file structure for the skill files.
- It is a basic structural check, not official Claude compatibility validation.
- The combined skill gives workflows and instructions; a compatible 2D animation renderer is still required for genuine character animation.
- No generated ZIP is claimed until the package command is run and the resulting archive is inspected.

## License

No open-source license has been selected for original repository files. Third-party reference projects retain their own licenses and restrictions.
