# VAMPIRE — Pending PR Work Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Corrigir inconsistências verificáveis entre PR #1 e PR #2, estabelecer governança de conteúdo e adicionar testes de regressão sem ultrapassar as evidências disponíveis.

**Architecture:** Manter a PR #1 como base narrativa e a PR #2 como evolução visual/engine. Usar os testes Node existentes para consistência documental e os checks Godot existentes para a prova técnica; não criar runtime paralelo nem inventar mecânicas de edição.

**Tech Stack:** GitHub API, Node.js 22, node:test, Godot Engine 4.8.0, GDScript.

**Spec:** `docs/superpowers/specs/2026-12-24-vampire-pending-work-design.md`

## Global Constraints

- Engine oficial da PR #2: Godot Engine 4.8.
- Requisitos Node: `>=22`.
- Projeto Godot: versão fixada em `game/.godot-version = 4.8.0`.
- Uma única entidade lógica deve sustentar as duas câmeras.
- Não misturar edição/fonte não aprovada nem copiar conteúdo protegido.
- Nenhum merge, fechamento, aprovação de revisão, retarget ou force-push.
- Manter a PR #1 como base da PR #2.

## Review Focus

- README e visão do produto divergentes da ADR de engine.
- Documentação que usa um SHA/run histórico para sugerir validação atual.
- Referências de fonte sem edição, licença ou proveniência explícita.
- Catálogos de classes que vazem regras entre Humano, Vampiro e Lobisomem.
- Confusão entre protótipo headless, homologação visual, benchmark e multiplayer pronto.

---

### Task 1: Governança de edição, fontes e licenciamento na PR #1

**Files:**
- Create: `docs/narrative/source-and-edition-governance.md`
- Modify: `docs/narrative/README.md`
- Modify: `docs/narrative/universe-and-classes.md`
- Modify: `scripts/validate-repository.mjs`
- Test: `tests/narrative-governance.test.mjs`

**Interfaces:**
- Consumes: PR #1 mantém `ADR-0001` em avaliação nesta camada-base.
- Produces: política documental que exige decisão registrada antes de publicar regras/valores e fonte/licença rastreáveis.

- [ ] **Step 1: Add failing test** — teste verifica que o documento de governança existe e contém campos obrigatórios: edição, fonte, licença/autorização, status e decisão responsável.
- [ ] **Step 2: Verify RED** — executar `npm test` na PR #1; o teste deve falhar pela ausência do documento.
- [ ] **Step 3: Add policy document and links** — definir estados `unselected`, `research-only`, `authorized`, `blocked`; proibir inferir edição e copiar texto/assets; registrar a decisão de edição como bloqueio de aprovação até confirmação do titular.
- [ ] **Step 4: Add structural validation** — incluir o novo documento na lista `requiredFiles`.
- [ ] **Step 5: Verify GREEN** — executar `npm test` e `npm run validate`; depois inspecionar a CI da PR #1.
- [ ] **Step 6: Commit** — commits na branch existente `chore/repository-foundation`.

### Task 2: Consistência documental da decisão Godot na PR #2

**Files:**
- Modify: `docs/product/vision.md`
- Modify: `docs/production/roadmap.md`
- Modify: `docs/decisions/ADR-0001-engine-selection.md`
- Modify: `docs/production/PR-002.md`
- Modify: `docs/visual/camera-modes.md`
- Modify: `game/README.md`
- Test: `tests/project-state.test.mjs`

**Interfaces:**
- Consumes: ADR-0001 aceita Godot 4.8 e README da PR #2 já declara protótipo técnico.
- Produces: documentos concordantes e referência durável à CI executada para cada HEAD, sem SHA antigo fixo.

- [ ] **Step 1: Add failing test** — afirmar que visão/roadmap identificam Godot 4.8 e que não existe frase declarando engine não escolhida; afirmar que docs de PR #2 não usam SHA/run antigo como validação corrente.
- [ ] **Step 2: Verify RED** — rodar `npm test` na PR #2; deve falhar pelas frases antigas.
- [ ] **Step 3: Update documents** — alinhar visão e roadmap à ADR; substituir referência histórica `e49958a`/run fixo por referência ao check associado ao HEAD exato da PR.
- [ ] **Step 4: Verify GREEN** — rodar `npm test`, `npm run validate` e CI da PR #2; inspecionar jobs Node e Godot.
- [ ] **Step 5: Commit** — commits na branch existente `feat/pr-002-visual-engine`.

### Task 3: Auditoria final dos limites de homologação

**Files:**
- Review: PR #1 e PR #2 diffs, corpos, comentários, revisões, threads, branches, checks e commits.

**Interfaces:**
- Consumes: HEADs finais produzidos por Tasks 1 e 2.
- Produces: relatório de aceite por requisito, com evidência e bloqueios não solucionáveis sem decisão, hardware, assets ou licença.

- [ ] **Step 1: Run fresh checks** — obter workflow runs e jobs dos SHAs finais.
- [ ] **Step 2: Inspect diffs** — verificar que os commits só alteraram os arquivos previstos.
- [ ] **Step 3: Inspect PR states** — confirmar PRs abertas/Draft, base correta e sem conflitos/revisões não tratadas.
- [ ] **Step 4: Report** — separar entregue, testado, homologado e bloqueado; não aprovar nem integrar.

---

## Execution status — 2026-12-24

- [x] Task 1 — PR #1: test-first governance document, narrative links, validator requirement and PR-001 acceptance gate committed to `chore/repository-foundation`. Current CI evidence: run #27 on HEAD `5ca58967acc6faca804b22d0ab5cec21caf7f0fb` succeeded.
- [x] Task 2, Steps 1–3 and 5 — PR #2: regression tests were authored first; old product-vision state and fixed historical Actions references were corrected; changes committed to `feat/pr-002-visual-engine`.
- [x] PR dependency sync — PR #2 branch received a two-parent integration commit `908d1d234d797c57964b8502e5258f3312fc5bb5` whose second parent is the current PR #1 HEAD. Tree overlay preserves PR #2 work and imports the PR #1 narrative-governance files. PR #2 base remains `chore/repository-foundation`.
- [x] Task 2, Step 4 — final post-sync CI on PR #2 HEAD `37a1764ff02cb0df7ba05694b266ba3f33356267`, run #30: all Node and Godot steps succeeded.
- [x] Task 3 — final diff/review/PR-state audit completed; see `docs/superpowers/reviews/2026-12-24-pending-work-self-review.md`.

The final post-sync PR #2 run #30 passed on HEAD `37a1764ff02cb0df7ba05694b266ba3f33356267`. Run #28 is historical and not used as evidence for the post-sync result.

## Self-review

- Spec coverage: governança de conteúdo e consistência documental cobertas; homologações externas continuam explicitamente bloqueadas.
- Steps: cada tarefa tem teste/alteração/validação separados.
- Type consistency: sem novas APIs de runtime.
- Review focus: falhas de metadados e rastreabilidade cobertas por testes; validação visual/rede depende de execução não headless.
- Proportion: plano restrito às duas PRs existentes e aos controles solicitados.
