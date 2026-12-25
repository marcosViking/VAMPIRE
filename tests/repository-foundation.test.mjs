import test from "node:test";
import assert from "node:assert/strict";
import { readFile, access } from "node:fs/promises";

const requiredFiles = [
  "README.md",
  "CONTRIBUTING.md",
  "SECURITY.md",
  ".github/workflows/ci.yml",
  "docs/product/vision.md",
  "docs/architecture/system-overview.md",
  "docs/decisions/ADR-0001-engine-selection.md"
];

test("VAMPIRE contém documentos e controles mínimos de engenharia", async () => {
  for (const file of requiredFiles) {
    await assert.doesNotReject(access(file), `Arquivo obrigatório ausente: ${file}`);
  }
});

test("metadados identificam VAMPIRE e validam a engine aprovada", async () => {
  const pkg = JSON.parse(await readFile("package.json", "utf8"));
  const adr = await readFile("docs/decisions/ADR-0001-engine-selection.md", "utf8");
  assert.equal(pkg.name, "vampire-dark-world");
  assert.match(adr, /Status:\*\* Aceita/i);
  assert.match(adr, /Godot Engine 4\.8 é a engine oficial do VAMPIRE/i);
});

test("arquivo de ambiente de exemplo não contém credenciais", async () => {
  const env = await readFile(".env.example", "utf8");
  assert.doesNotMatch(env, /(api[_-]?key|token|password|secret)\s*=/i);
});

test("validador estrutural existe e cobre arquivos obrigatórios", async () => {
  const validator = await readFile("scripts/validate-repository.mjs", "utf8");
  assert.match(validator, /requiredFiles/);
  assert.match(validator, /process\.exitCode/);
});
