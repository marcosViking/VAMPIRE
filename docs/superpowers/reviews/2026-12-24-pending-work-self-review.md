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
- Implementada prova ENet entre servidor e cliente em processos Godot headless distintos: rejeição de input inválido, cálculo de estado no servidor e replicação por RPC de autoridade.
- Adicionadas silhuetas procedurais de placeholder para Humano, Vampiro e Lobisomem, com troca no mesmo personagem lógico e testes headless.
- O HUD mostra a classe selecionada e o protótipo usa as teclas 1/2/3 para alternar a apresentação sem trocar o CharacterBody3D.
- Sincronizada a branch da PR #2 com o HEAD atualizado da PR #1 por commit de integração na própria branch da PR #2, mantendo os arquivos de ambas as frentes e a dependência PR #1 → PR #2.

## Verificação automatizada

| Verificação | HEAD | Execução | Resultado |
|---|---|---:|---|
| PR #1 — validação, Node e testes narrativos | `ca6f6494c676701df2ef04deb059daca2a83d67a` | #36 | Sucesso histórico |
| PR #2 — Node, Godot 4.8, classes, câmeras, boot e ENet | `1d10fceb9cfe45a7a512aad0d2fa7887cac0f37a` | #54 | Sucesso histórico |
| PR #2 — mesmo conjunto de verificações | `de113c53b63b6edf1e936abeffc7c17e95ca4e90` | #56 | Sucesso no HEAD então corrente |

A execução #54, no HEAD histórico `1d10fceb9cfe45a7a512aad0d2fa7887cac0f37a`, concluiu:
- `npm run validate`;
- `npm test`;
- instalação/verificação Godot 4.8.0;
- importação headless do projeto;
- teste das duas câmeras e do movimento;
- boot headless da cena principal;
- servidor e cliente ENet em processos separados;
- rejeição de vetor inválido no servidor;
- aplicação de movimento no servidor e replicação para o cliente por RPC de autoridade;
- troca procedural Humano/Vampiro/Lobisomem, remoção da malha anterior e restauração de Humano.

A suíte foi executada no GitHub Actions, no ambiente definido pelo workflow. Não foi feita homologação gráfica local nesta sessão.

## Findings

### Critical
Nenhum defeito crítico foi encontrado no diff alterado.

### Important
Nenhum defeito importante remanescente foi encontrado nas mudanças documentais/testes executadas. Permanecem gates de produto e validação fora do alcance de uma CI headless, listados abaixo.

### Minor — deferred
- O protótipo usa primitivas geométricas low-poly para cada classe; ainda não possui modelos, rigs, animações, materiais de produção, roupa modular ou assets finais.
- Não existe braço/arma de primeira pessoa nem conjunto final de VFX.
- O protótipo de câmera usa cenário graybox; não representa uma fatia vertical de produção.
- O renderer Compatibility ainda não foi comparado com Mobile em hardware-alvo.
- A prova ENet é local e mínima; não valida exportação binária do servidor, contas, autenticação, matchmaking, reconexão, persistência, latência, perda de pacotes ou escala.

## Rulings

1. **Edição canônica não selecionada por inferência.** A decisão fica com a direção do projeto, acompanhada de fonte primária e avaliação dos direitos para o uso planejado. Custo se esta decisão for tomada incorretamente: mistura incompatível de regras, catálogos e possível violação de propriedade intelectual.
2. **Sem declarar homologação visual, benchmark ou multiplayer concluídos sem evidência apropriada.** CI headless prova importação, testes determinísticos, boot e o round-trip ENet básico descrito; não prova qualidade visual/renderização em GPU, exportação de servidor de produção, segurança de sessão ou escalabilidade. Custo se esta distinção estiver errada: aceitar uma arquitetura sem validar desempenho, apresentação ou integridade da simulação.
3. **PR #2 mantém PR #1 como base e foi atualizada com a árvore do HEAD atual da PR #1.** O commit de sincronização fica na branch de trabalho da PR #2; não integra nenhuma PR em `main`. Custo se essa integração estiver incorreta: diff duplicado, divergência de base ou perda de rastreabilidade.

## Parecer

- As duas PRs continuam abertas; esta auto-revisão não é uma revisão independente.
- A PR #2 permanece empilhada sobre a branch da PR #1. O sync mais recente incorporou o HEAD atualizado `1db5e2fbd6ab96eea0cdf240a11c17de80a718a3` por meio do commit `f577d2e098e9796c4479718026804cf2de8e862c`.
- As execuções #36, #54 e #56 são históricas dos SHAs listados; a CI do HEAD final deve ser validada no check vinculado a esse SHA.
- Ambas estão mergeable segundo a API do GitHub.
- Não há comentários, revisões ou threads de revisão registrados.
- Nenhuma aprovação, fechamento ou merge de PR foi realizado.

**Limite do parecer:** o escopo de merge foi restringido à documentação interna da PR #1 e ao marco de protótipo técnico/documental da PR #2. Edição canônica, direitos para uso/publicação, assets finais, inspeção gráfica, benchmark e multiplayer de produção continuam como gates do produto/roadmap e não podem ser declarados concluídos. A revisão independente do diff atual continua pendente e é necessária antes de aprovar o merge.

## Atualização posterior — decisão editorial da direção (2026-12-24)

A direção definiu V5 como referência canônica interna exclusivamente para o domínio Vampiro e conteúdo original para o VAMPIRE. A decisão foi registrada na ADR-0002 e substitui o Ruling 1 acima, que era correto no momento da auto-revisão, mas foi superado pela decisão posterior. Humanos e Lobisomens usam sistemas próprios; Revised não integra o cânone operacional.

A atualização da PR #1 separou o aceite documental dos gates de direitos/publicação. A CI #65 apontou erro de sintaxe em regex do teste narrativo; a expressão foi corrigida e a CI #66 passou no HEAD cf6b6457b215feab85edffaaf2f5afc221ea2d7d. O HEAD histórico não deve ser usado como prova de CI para commits posteriores.

Esta auto-revisão continua não sendo independente. Não há revisão externa registrada. A escolha V5 não representa licença, autorização ou afiliação; avaliação de direitos de elementos identificadores, homologação narrativa e homologação visual permanecem pendentes.
