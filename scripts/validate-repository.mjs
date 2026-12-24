import { access, readdir } from "node:fs/promises";
import path from "node:path";

const requiredFiles = [
  "README.md",
  "CONTRIBUTING.md",
  "SECURITY.md",
  "package.json",
  ".github/workflows/ci.yml",
  ".github/pull_request_template.md",
  "docs/product/vision.md",
  "docs/architecture/system-overview.md",
  "docs/decisions/ADR-0001-engine-selection.md",
  "docs/decisions/ADR-0002-narrative-baseline.md",
  "docs/production/roadmap.md",
  "docs/quality/definition-of-done.md",
  "docs/narrative/source-and-edition-governance.md",
  "tests/narrative-governance.test.mjs",
  "tests/repository-foundation.test.mjs"
];

const requiredDirectories = [
  ".github", "assets", "backend", "config", "docs",
  "game", "scripts", "tests", "tools"
];

async function exists(target) {
  try {
    await access(target);
    return true;
  } catch {
    return false;
  }
}

async function countFiles(directory) {
  let total = 0;
  for (const entry of await readdir(directory, { withFileTypes: true })) {
    const fullPath = path.join(directory, entry.name);
    if (entry.isDirectory()) total += await countFiles(fullPath);
    else total += 1;
  }
  return total;
}

const missingFiles = [];
for (const file of requiredFiles) {
  if (!(await exists(file))) missingFiles.push(file);
}

const missingDirectories = [];
for (const directory of requiredDirectories) {
  if (!(await exists(directory))) missingDirectories.push(directory);
}

if (missingFiles.length || missingDirectories.length) {
  console.error("Falha na validação da fundação.");
  for (const item of missingFiles) console.error("Arquivo ausente: " + item);
  for (const item of missingDirectories) console.error("Diretório ausente: " + item);
  process.exitCode = 1;
} else {
  console.log("Validação concluída: " + requiredDirectories.length + " diretórios e " + await countFiles(".") + " arquivos.");
}
