import test from "node:test";
import assert from "node:assert/strict";
import { readFile, access } from "node:fs/promises";

const documentPath = "docs/narrative/source-and-edition-governance.md";

test("governança de fontes exige edição, proveniência, licença e decisão rastreáveis", async () => {
  await assert.doesNotReject(access(documentPath));
  const policy = await readFile(documentPath, "utf8");

  for (const field of [
    /edição de referência/i,
    /fonte primária/i,
    /licença|autorização/i,
    /status|estado/i,
    /responsável pela decisão/i
  ]) {
    assert.match(policy, field);
  }
});

test("não presume edição canônica nem declara licença sem evidência", async () => {
  const policy = await readFile(documentPath, "utf8");
  assert.match(policy, /não foi selecionada/i);
  assert.match(policy, /não comprova.*licença|não comprova.*autorização|não são evidência de licença/i);
  assert.match(policy, /não reproduzir|não copiar/i);
});
