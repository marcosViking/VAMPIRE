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
- [x] **Step 4: Verify GREEN** — CI #54 aprovou essas verificações no HEAD histórico `1d10fceb9cfe45a7a512aad0d2fa7887cac0f37a`; não representa commits documentais posteriores.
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
- [x] CI #54 executou Node, Godot 4.8, câmeras, boot e rede com sucesso no HEAD histórico então testado.
- [x] Limites da prova documentados: não é servidor exportado nem valida autenticação, persistência, matchmaking, reconexão, perda de pacotes ou escala.

### Task 4: Protótipos visuais procedurais das três classes

**Files:**
- Create: `game/scripts/character_visual.gd`
- Modify: `game/scripts/player_controller.gd`
- Modify: `game/scenes/player.tscn`
- Modify: `game/scripts/main.gd`
- Modify: `game/tests/dual_camera_smoke_test.gd`
- Modify: `tests/project-state.test.mjs`
- Modify: `game/README.md`
- Modify: `docs/visual/art-direction.md`
- Modify: `docs/production/PR-002.md`
- Modify: `docs/production/roadmap.md`
- Modify: `docs/decisions/ADR-0001-engine-selection.md`

- [x] Construir silhueta geométrica placeholder para Humano, Vampiro e Lobisomem sem assets de terceiros.
- [x] Permitir alternância pelas teclas 1, 2 e 3 sem trocar o CharacterBody3D nem duplicar o estado.
- [x] Atualizar HUD para exibir a classe selecionada.
- [x] Ampliar o smoke test para validar meshes/partes de cada classe e remoção da apresentação anterior.
- [x] Marcar os placeholders como protótipo; manter modelos, rigs, animações e VFX finais como pendentes.
- [x] CI #54 validou a importação, a troca entre as três classes, câmeras, boot e ENet no HEAD histórico então testado.

### Task 5: Auditoria final dos limites de homologação

**Files:**
- Review: PR #1 e PR #2 diffs, corpos, comentários, revisões, threads, branches, checks e commits.

**Interfaces:**
- Consumes: HEADs finais produzidos por Tasks 1 a 4.
- Produces: relatório de aceite por requisito, com evidência e bloqueios não solucionáveis sem decisão, hardware, assets ou licença.

- [x] **Step 1: Run fresh checks** — PR #1 run #36 e PR #2 run #56 concluídas com sucesso nos HEADs então vigentes; commits posteriores exigem check próprio no novo SHA.
- [x] **Step 2: Inspect diffs** — diffs finais revisados; mudanças adicionais confinadas ao protótipo, testes e documentação das PRs existentes.
- [x] **Step 3: Inspect PR states** — PRs abertas e Draft; PR #2 baseada no HEAD da PR #1; ambas mergeable, sem comentários/revisões/threads.
- [x] **Step 4: Report** — entregue/testado separado de homologação e bloqueios; nenhuma PR aprovada ou integrada.

---

## Execution status — 2026-12-24

- [x] Task 1 — PR #1: governança de fonte, links, validador obrigatório e checklist narrativo concluídos; novos testes também cobrem a ficha Storyteller e a separação de classes. CI run #36 validou o HEAD histórico `ca6f6494c676701df2ef04deb059daca2a83d67a` antes da atualização do escopo documental.
- [x] Task 2 — PR #2: regressões documentais corrigidas; CI #54 validou o HEAD histórico `1d10fceb9cfe45a7a512aad0d2fa7887cac0f37a`.
- [x] PR dependency sync — PR #2 branch received a two-parent integration commit `25cbfc84cc326d4efa0f2bfbfaa729c85b1de13a`, then a second sync commit `f577d2e098e9796c4479718026804cf2de8e862c` whose second parent is the updated PR #1 HEAD `1db5e2fbd6ab96eea0cdf240a11c17de80a718a3`. PR #2 base remains `chore/repository-foundation`.
- [x] Task 3 — prova ENet autoritativa entre dois processos concluída; CI #54 verde no HEAD histórico `1d10fceb9cfe45a7a512aad0d2fa7887cac0f37a`.
- [x] Task 4 — silhuetas procedurais placeholder das três classes, alternância e regressão automatizada concluídas; CI #54 verde.
- [x] Task 5 — auditoria final de diff, branches, base empilhada, comentários, revisões, threads e checks concluída.

## Self-review

- Spec coverage: governança de conteúdo, consistência documental, prova de rede e protótipos de silhueta das classes cobertos; homologações externas continuam explicitamente bloqueadas.
- Steps: cada tarefa tem teste/alteração/validação separados.
- Type consistency: sem novas APIs de runtime.
- Review focus: falhas de metadados, rastreabilidade, alternância das classes e round-trip ENet cobertos por testes; homologação visual, benchmark e multiplayer de produção continuam exigindo evidência apropriada.
- Proportion: plano restrito às duas PRs existentes e aos controles solicitados.


## Limite de aceite para integração

- PR #1 é uma entrega documental interna e neutra em relação à edição. A seleção do cânone e a autorização de direitos permanecem gates para implementar/publicar conteúdo mecânico, não declarações concluídas.
- PR #2 é o marco de protótipo descrito em `docs/production/PR-002.md`. Modelos finais, homologação gráfica, benchmark e multiplayer de produção seguem no roadmap.
- As execuções #36 e #56 citadas acima são evidências históricas dos SHAs indicados. Para qualquer atualização posterior, somente o check vinculado ao HEAD corrente comprova aquele estado.
- A revisão independente ainda é necessária. A auto-revisão deste plano não a substitui.

## Atualização de execução após decisão da direção — 2026-12-24

A direção decidiu V5 como baseline canônica interna apenas para o domínio Vampiro e conteúdo original para o produto. A decisão substitui a premissa anterior deste plano de não selecionar edição. ADR-0002 e a política de governança registram o limite: decisão editorial não é licença nem autorização. Humanos e Lobisomens permanecem sistemas originais do VAMPIRE.

Na PR #1, a CI #65 revelou erro de sintaxe no teste narrative-governance.test.mjs (barra não escapada em vantagens/defeitos). A expressão foi corrigida para /vantagens[/]defeitos/i; a CI #66 passou no HEAD cf6b6457b215feab85edffaaf2f5afc221ea2d7d.

A sincronização da PR #2 integra o HEAD atualizado da PR #1 somente na branch da PR #2, sem merge de pull request para main. Revisão independente, homologação visual e gates externos de direitos continuam pendentes.
