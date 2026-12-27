import { readFileSync, existsSync } from "node:fs";

const targets = ["SKILL.md", "skills/skill-360-maker/SKILL.md", "skills/zyvex-2d-anime-pipeline/SKILL.md", "skills/zyvex-anime-production-toolkit/SKILL.md"];
let failed = false;

for (const file of targets) {
  if (!existsSync(file)) {
    console.error(`FAIL: missing ${file}`);
    failed = true;
    continue;
  }

  const content = readFileSync(file, "utf8");
  const frontmatter = content.match(/^---\r?\n([\s\S]*?)\r?\n---/);

  if (!frontmatter) {
    console.error(`FAIL: ${file} has no YAML frontmatter`);
    failed = true;
    continue;
  }

  for (const field of ["name:", "description:"]) {
    if (!frontmatter[1].split(/\r?\n/).some(line => line.startsWith(field))) {
      console.error(`FAIL: ${file} missing frontmatter field ${field}`);
      failed = true;
    }
  }

  if (content.trim().length < 200) {
    console.error(`FAIL: ${file} is unexpectedly short`);
    failed = true;
  } else if (!failed) {
    console.log(`PASS: ${file}`);
  }
}

if (failed) process.exit(1);
console.log("Skill structure checks passed.");
