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
test("GitHub Actions fixa actions externas em SHAs imutáveis", async () => {
  const workflow = await readFile(".github/workflows/ci.yml", "utf8");
  const references = workflow
    .split(/\r?\n/)
    .filter((line) => /^\s*(?:-\s*)?uses:\s*/.test(line))
    .map((line) => line.trim().replace(/^(?:-\s*)?uses:\s*/, ""));

  assert.ok(references.length > 0, "o workflow deve declarar pelo menos uma action");
  for (const reference of references) {
    assert.match(
      reference,
      /^[^@]+@[a-f0-9]{40}$/i,
      `Action deve ser fixada em SHA completo: ${reference}`
    );
  }
  assert.ok(references.includes("actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1"));
  assert.ok(references.includes("actions/setup-node@8fccf151e3ba8038c300f83b40c8fd1e94f9c5ce"));
});
