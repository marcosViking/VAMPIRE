# Revisão final — resolução das pendências PR #1 e PR #2

**Data:** 2026-12-24  
**Método:** auto-revisão do autor; não há revisor independente externo registrado.  
**Repositório:** `marcosViking/VAMPIRE`

## Escopo efetivamente alterado

### PR #1 — Narrativa e Conteúdo

- Adicionada política formal de edição, proveniência, fontes, direitos de uso e estados de aprovação.
- Explicitado que V5 e Revised são referências separadas e não podem ser combinadas silenciosamente.
- Documentadas como pesquisa, sem autorização de reprodução, as referências conhecidas: materiais de Vampiro: A Máscara, Storyteller’s Companion (Revised), Renegade V5 Storyteller’s Toolkit e MestreRPG.
- Ligada a política ao README narrativo, ao documento de universo/classes e ao validador estrutural.
- Atualizados os critérios da PR #1 para separar governança entregue de decisão de edição/licenciamento ainda pendente.
- Adicionados testes para exigir edição, fonte primária, direitos, estado e responsável pela decisão.
- Adicionados testes para a presença das etapas da ficha Storyteller, grupos essenciais e separação dos catálogos por classe.
- Marcados como atendidos os critérios documentais já cobertos; edição e direitos continuam bloqueados.

### PR #2 — Direção Visual e Godot 4.8

- Corrigida a visão do produto que ainda dizia que a engine não havia sido escolhida.
- Removidos SHA e número de execução antigos usados como se fossem evidência da CI atual.
- Documentado que o resultado vigente deve ser conferido no check associado ao HEAD atual.
- Esclarecida a diferença entre teste técnico headless e homologação visual em ambiente gráfico.
- Adicionados testes para impedir regressões de engine, referências de CI obsoletas e confusão entre protótipo, homologação, benchmark e multiplayer.
- Sincronizada a branch da PR #2 com o HEAD atualizado da PR #1 por commit de integração na própria branch da PR #2, mantendo os arquivos de ambas as frentes e a dependência PR #1 → PR #2.

## Verificação automatizada

| Verificação | HEAD | Execução | Resultado |
|---|---|---:|---|
| PR #1 — Node, validação estrutural e testes narrativos | `ca6f6494c676701df2ef04deb059daca2a83d67a` | #33 | Aprovado |
| PR #2 — Node, validação estrutural e testes Godot | `37a1764ff02cb0df7ba05694b266ba3f33356267` | #30 | Aprovado antes da última sincronização da PR #1; não é evidência do HEAD mais recente |

A execução #30 (no HEAD anterior à sincronização adicional da PR #1) concluiu:
- `npm run validate`;
- `npm test`;
- instalação/verificação Godot 4.8.0;
- importação headless do projeto;
- teste das duas câmeras e do movimento;
- boot headless da cena principal.

A suíte foi executada no GitHub Actions, no ambiente definido pelo workflow. Não foi feita homologação gráfica local nesta sessão.

## Findings

### Critical
Nenhum defeito crítico foi encontrado no diff alterado.

### Important
Nenhum defeito importante remanescente foi encontrado nas mudanças documentais/testes executadas. Permanecem gates de produto e validação fora do alcance de uma CI headless, listados abaixo.

### Minor — deferred
- O protótipo ainda usa uma cápsula genérica, sem rig, animações, materiais, assets ou modelos de classe finais.
- Não existe braço/arma de primeira pessoa nem conjunto final de VFX.
- O protótipo de câmera usa cenário graybox; não representa uma fatia vertical de produção.
- O renderer Compatibility ainda não foi comparado com Mobile em hardware-alvo.

## Rulings

1. **Edição canônica não selecionada por inferência.** A decisão fica com a direção do projeto, acompanhada de fonte primária e avaliação dos direitos para o uso planejado. Custo se esta decisão for tomada incorretamente: mistura incompatível de regras, catálogos e possível violação de propriedade intelectual.
2. **Sem declarar homologação visual, benchmark ou multiplayer concluídos sem evidência apropriada.** CI headless prova importação, testes determinísticos e boot, não qualidade visual/renderização em GPU nem autoridade de servidor em rede. Custo se esta distinção estiver errada: aceitar uma arquitetura sem validar desempenho, apresentação ou integridade da simulação.
3. **PR #2 mantém PR #1 como base e foi atualizada com a árvore do HEAD atual da PR #1.** O commit de sincronização fica na branch de trabalho da PR #2; não integra nenhuma PR em `main`. Custo se essa integração estiver incorreta: diff duplicado, divergência de base ou perda de rastreabilidade.

## Parecer

- As duas PRs continuam abertas e em Draft.
- A PR #2 recebeu nova sincronização com o HEAD `ca6f6494c676701df2ef04deb059daca2a83d67a` da PR #1 por commit de integração `25cbfc84cc326d4efa0f2bfbfaa729c85b1de13a`; a CI dessa nova árvore precisa ser consultada no check ligado ao HEAD mais recente.
- Ambas estão mergeable segundo a API do GitHub.
- Não há comentários, revisões ou threads de revisão registrados.
- Nenhuma aprovação, fechamento ou merge de PR foi realizado.

**Não marcar como pronta para merge:** PR #1 ainda exige decisão formal de edição e direitos; PR #2 ainda exige assets/rig/animações, validação gráfica, benchmark e teste real de multiplayer/servidor dedicado, além de revisão independente e homologação funcional.
