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

test("a ficha Storyteller documenta o fluxo completo e os grupos essenciais", async () => {
  const sheet = await readFile("docs/narrative/character-creation-storyteller.md", "utf8");
  for (const field of [
    /conceito/i,
    /classe/i,
    /atributos/i,
    /habilidades/i,
    /antecedentes/i,
    /vantagens\/defeitos/i,
    /aparência/i,
    /história e revisão/i,
    /confirmação/i,
    /recursos derivados/i
  ]) {
    assert.match(sheet, field);
  }
});

test("a especificação mantém Humanos, Vampiros e Lobisomens em catálogos separados", async () => {
  const universe = await readFile("docs/narrative/universe-and-classes.md", "utf8");
  const sheet = await readFile("docs/narrative/character-creation-storyteller.md", "utf8");
  assert.match(universe, /## Humano/i);
  assert.match(universe, /## Vampiro/i);
  assert.match(universe, /## Lobisomem/i);
  assert.match(sheet, /catálogos de Humanos, Vampiros e Lobisomens precisam de namespace e validação próprios/i);
});

test("PR 01 separa o aceite da base documental dos gates de cânone e publicação", async () => {
  const scope = await readFile("docs/production/PR-001.md", "utf8");
  assert.match(scope, /Critérios de aceite desta entrega documental/i);
  assert.match(scope, /Gates de conteúdo e publicação — fora do merge desta base/i);
  assert.match(scope, /não concede permissão de uso de propriedade intelectual/i);
  assert.match(scope, /CI verde associada ao HEAD exato/i);
  assert.match(scope, /Revisão independente/i);
});
