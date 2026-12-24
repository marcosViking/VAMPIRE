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
- Nenhum merge de PR para `main`, fechamento, aprovação de revisão, retarget ou force-push.
- Atualizações fast-forward na branch da PR #2 são permitidas somente para integrar o HEAD da PR #1 como base da pilha.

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

- [x] **Step 1: Add failing test** — teste verifica que o documento de governança existe e contém campos obrigatórios: edição, fonte, licença/autorização, estado e decisão responsável.
- [x] **Step 2: Verify RED** — teste executado antes do documento e falhou por ausência do arquivo; RED confirmado.
- [x] **Step 3: Add policy document and links** — definir estados `unselected`, `research-only`, `authorized`, `blocked`; proibir inferir edição e copiar texto/assets; registrar a decisão de edição como bloqueio de aprovação até confirmação do titular.
- [x] **Step 4: Add structural validation** — incluir o novo documento na lista `requiredFiles`.
- [x] **Step 5: Verify GREEN** — executar `npm test` e `npm run validate`; depois inspecionar a CI da PR #1.
- [x] **Step 6: Commit** — commits na branch existente `chore/repository-foundation`.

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

- [x] **Step 1: Add failing test** — cobertura adicionada para visão/roadmap, SHA/run antigo e diferença entre protótipo e homologação.
- [x] **Step 2: Verify RED** — testes reproduziram as inconsistências de engine, evidência antiga e linguagem de homologação antes das correções.
- [x] **Step 3: Update documents** — alinhar visão e roadmap à ADR; substituir referência histórica `e49958a`/run fixo por referência ao check associado ao HEAD exato da PR.
- [x] **Step 4: Verify GREEN** — CI #41 no HEAD `50e94e9cada0f5d96aa562f4f73beb49ad330465` aprovou validação, Node, importação Godot 4.8, smoke test de câmeras, boot e round-trip ENet.
- [x] **Step 5: Commit** — commits na branch existente `feat/pr-002-visual-engine`.

### Task 3: Prova de conceito multiplayer autoritativa na PR #2

**Files:**
- Create: `game/tests/network_harness.gd`
- Create: `game/tests/network_smoke_test.gd`
- Create: `game/tests/run_network_smoke.sh`
- Modify: `.github/workflows/ci.yml`
- Modify: `tests/project-state.test.mjs`
- Modify: `docs/decisions/ADR-0001-engine-selection.md`
- Modify: `docs/production/PR-002.md`
- Modify: `docs/production/roadmap.md`
- Modify: `game/README.md`

- [x] Teste Node exige harness, RPC cliente, RPC de autoridade e execução na CI.
- [x] Servidor ENet e cliente executados em processos separados.
- [x] Entrada inválida rejeitada no servidor por limite de vetor.
- [x] Servidor calcula estado e replica apenas o resultado autoritativo ao cliente.
- [x] CI #41 executou os passos Node, Godot 4.8, câmeras, boot e rede com sucesso.
- [x] Limites da prova documentados: não é servidor exportado nem valida autenticação, persistência, matchmaking, reconexão, perda de pacotes ou escala.

### Task 4: Auditoria final dos limites de homologação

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

- [x] Task 1 — PR #1: governança de fonte, links, validador obrigatório e checklist narrativo concluídos; novos testes também cobrem a ficha Storyteller e a separação de classes. CI run #33 no HEAD `ca6f6494c676701df2ef04deb059daca2a83d67a` concluída com sucesso.
- [x] Task 2 — PR #2: regressões documentais corrigidas e CI #41 no HEAD `50e94e9cada0f5d96aa562f4f73beb49ad330465` aprovada.
- [x] PR dependency sync — PR #2 branch received a two-parent integration commit `25cbfc84cc326d4efa0f2bfbfaa729c85b1de13a` whose second parent is PR #1 HEAD `ca6f6494c676701df2ef04deb059daca2a83d67a`. PR #2 base remains `chore/repository-foundation`.
- [x] Task 3 — ENet proof-of-concept completed; CI #41 passed on HEAD `50e94e9cada0f5d96aa562f4f73beb49ad330465`.
- [ ] Task 4 — repeat final diff/review/PR-state audit after README update.

## Self-review

- Spec coverage: governança de conteúdo, consistência documental e prova de rede cliente-servidor cobertas; homologações externas continuam explicitamente bloqueadas.
- Steps: cada tarefa tem teste/alteração/validação separados.
- Type consistency: sem novas APIs de runtime.
- Review focus: falhas de metadados e rastreabilidade cobertas por testes; validação visual/rede depende de execução não headless.
- Proportion: plano restrito às duas PRs existentes e aos controles solicitados.
