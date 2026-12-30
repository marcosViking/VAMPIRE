import fs from "node:fs";
import path from "node:path";

const root = process.cwd();
const ignored = new Set([".git", "node_modules", ".godot", "Binaries", "Intermediate", "Saved", "DerivedDataCache"]);
const required = [
  "README.md",
  "CONTRIBUTING.md",
  "package.json",
  "analysis/QUALITY-GATES.md",
  ".github/workflows/ci.yml",
];

function walk(dir, files = []) {
  for (const entry of fs.readdirSync(dir, { withFileTypes: true })) {
    if (ignored.has(entry.name)) continue;
    const full = path.join(dir, entry.name);
    if (entry.isDirectory()) walk(full, files);
    else files.push(path.relative(root, full).replaceAll(path.sep, "/"));
  }
  return files;
}

const files = walk(root);
const missing = required.filter((file) => !fs.existsSync(path.join(root, file)));
const unrealProjects = files.filter((file) => file.toLowerCase().endsWith(".uproject"));
const godotProjects = files.filter((file) => file === "game/project.godot" || file.endsWith(".godot"));
const packageJson = JSON.parse(fs.readFileSync(path.join(root, "package.json"), "utf8"));
const checks = {
  required_files: missing.length === 0,
  npm_validate_script: Boolean(packageJson.scripts?.validate),
  npm_test_script: Boolean(packageJson.scripts?.test),
};

const report = [
  "# VAMPIRE Engineering Analysis",
  "",
  `- Revision: ${process.env.GITHUB_SHA ?? "local"}`,
  `- Unreal projects: ${unrealProjects.length}`,
  `- Godot project files: ${godotProjects.length}`,
  "",
  "## Foundation checks",
  ...Object.entries(checks).map(([name, passed]) => `- ${passed ? "PASS" : "FAIL"} — ${name}`),
  "",
  "## Engine evidence",
  unrealProjects.length
    ? `- Unreal project detected: ${unrealProjects.join(", ")}. Native UHT/UBT build is required.`
    : "- No Unreal .uproject found in this revision. Do not infer Unreal runtime readiness.",
  godotProjects.length
    ? "- Godot files detected. Treat their tests as legacy regression unless the PR explicitly targets Godot."
    : "- No Godot project files detected.",
  "",
  "## Missing required files",
  ...(missing.length ? missing.map((file) => `- ${file}`) : ["- None"]),
  "",
  "Static repository analysis is not a substitute for native engine builds, runtime gameplay tests, visual review, hardware benchmarks or independent PR review.",
].join("\n");

console.log(report);
if (process.env.GITHUB_STEP_SUMMARY) {
  fs.appendFileSync(process.env.GITHUB_STEP_SUMMARY, report + "\n");
}
if (missing.length || Object.values(checks).some((passed) => !passed)) {
  process.exitCode = 1;
}
