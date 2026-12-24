import test from "node:test";
import assert from "node:assert/strict";
import { readFile, access } from "node:fs/promises";

const documentPath = "docs/narrative/source-and-edition-governance.md";
const decisionPath = "docs/decisions/ADR-0002-narrative-baseline.md";

test("governança registra V5 como baseline vampírica e conteúdo original", async () => {
  await assert.doesNotReject(access(documentPath));
  await assert.doesNotReject(access(decisionPath));
  const policy = await readFile(documentPath, "utf8");
  const decision = await readFile(decisionPath, "utf8");

  for (const field of [
    /edição de referência/i,
    /fonte primária/i,
    /licença|autorização/i,
    /status|estado/i,
    /responsável pela decisão/i,
    /V5 é a referência canônica interna para o domínio Vampiro/i,
    /Todo conteúdo criado para VAMPIRE deve ser original/i
  ]) {
    assert.match(policy, field);
  }
  assert.match(decision, /V5 é a única edição de referência interna/i);
  assert.match(decision, /conteúdo.*original/i);
});

test("política separa V5 de Humanos e Lobisomens e não presume licença", async () => {
  const policy = await readFile(documentPath, "utf8");
  assert.match(policy, /Humanos e Lobisomens usam conteúdo e regras originais/i);
  assert.match(policy, /V5 não é fonte de regras para Lobisomens/i);
  assert.match(policy, /não constitui licença|não é licença|não autoriza reprodução/i);
  assert.match(policy, /não copiar|não reproduzir/i);
  assert.match(policy, /Revised não é edição operacional/i);
  assert.match(policy, /direitos de terceiros ainda pendente/i);
});

test("a ficha detalha fluxo, dados e apresentação original", async () => {
  const sheet = await readFile("docs/narrative/character-creation-storyteller.md", "utf8");
  for (const field of [
    /conceito/i,
    /classe/i,
    /atributos/i,
    /habilidades/i,
    /antecedentes/i,
    /vantagens[/]defeitos/i,
    /aparência/i,
    /história e revisão/i,
    /confirmação/i,
    /recursos derivados/i,
    /interface.*originais/i
  ]) {
    assert.match(sheet, field);
  }
});

test("as três classes mantêm sistemas e catálogos separados", async () => {
  const universe = await readFile("docs/narrative/universe-and-classes.md", "utf8");
  const sheet = await readFile("docs/narrative/character-creation-storyteller.md", "utf8");
  assert.match(universe, /## Humano/i);
  assert.match(universe, /## Vampiro/i);
  assert.match(universe, /## Lobisomem/i);
  assert.match(universe, /V5 é fonte de referência apenas para o domínio Vampiro/i);
  assert.match(sheet, /catálogos de Humanos, Vampiros e Lobisomens|catálogos.*separados/i);
});

test("PR 01 separa o aceite da base documental dos gates de cânone e publicação", async () => {
  const scope = await readFile("docs/production/PR-001.md", "utf8");
  assert.match(scope, /Critérios de aceite desta entrega documental/i);
  assert.match(scope, /Gates de conteúdo e publicação — fora do merge desta base/i);
  assert.match(scope, /não concede permissão de uso de propriedade intelectual/i);
  assert.match(scope, /CI verde associada ao HEAD exato/i);
  assert.match(scope, /Revisão independente/i);
});
