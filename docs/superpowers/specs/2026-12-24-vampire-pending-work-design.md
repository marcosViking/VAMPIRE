# VAMPIRE — Design de resolução das pendências das PRs 01 e 02

**Data:** 2026-12-24  
**Escopo:** PR #1 (Narrativa e Conteúdo) e PR #2 (Direção Visual, Câmeras e Godot 4.8).

## Intenção

Elevar a qualidade das duas PRs com evidência rastreável, remover inconsistências documentais, automatizar controles de regressão e transformar decisões externas ainda pendentes em bloqueios explícitos. A prioridade é impedir que documentação, CI ou protótipos sejam apresentados como homologação que não ocorreu.

## Estado confirmado

- PR #1 é a base narrativa e continua empilhada sobre `main`.
- PR #2 depende da PR #1 e contém a decisão aceita de Godot Engine 4.8.
- O projeto Godot contém um único `CharacterBody3D`, duas câmeras e um smoke test headless.
- A CI atual valida a estrutura, testes Node, importação Godot, alternância das câmeras, movimento e inicialização headless.
- Ainda não há evidência de inspeção visual em hardware gráfico, benchmark comparável, modelos/classes finais, teste real de autoridade multiplayer nem licença de uso de propriedade intelectual de terceiros.

## Objetivos

1. Formalizar a governança de edição, fontes, proveniência e licenciamento da PR #1 sem inventar uma edição canônica ou reproduzir material protegido.
2. Garantir que a visão do produto, roadmap, README e ADR concordem que Godot 4.8 é a engine oficial na evolução da PR #2.
3. Remover referências a SHAs/run IDs históricos como se provassem a CI do HEAD atual.
4. Ampliar testes automatizados para detectar essas regressões documentais.
5. Preservar a separação dos escopos: PR #1 narrativa/fonte; PR #2 visual/engine.
6. Manter ambas as PRs abertas em Draft. Não fazer merge, fechar, aprovar revisão, retargetear nem reescrever histórico.

## Abordagens consideradas

### A. Corrigir apenas texto
Menor custo, mas erros de status voltariam a aparecer sem que a CI detectasse.

### B. Corrigir documentação e criar testes de consistência — escolhida
Adiciona controles automatizados pequenos, mantém o produto independente de edição ainda não aprovada e usa a CI já existente. É a abordagem proporcional ao estado atual do repositório.

### C. Marcar PRs como prontas ou integrar
Inadequado: depende de homologação externa e autorização explícita de merge. Não será executado.

## Regras de decisão

- Godot Engine 4.8 permanece a decisão aprovada da direção e é a engine oficial da PR #2.
- A edição de Vampiro: A Máscara não será inferida de referências isoladas (V5, Revised ou outras). O repositório deve exigir decisão formal de edição e fonte antes de fixar fórmulas, custos, catálogos ou texto canônico.
- A pesquisa do MestreRPG é referência de arquitetura/adaptação; não autoriza copiar código, runtime, dados, textos, artes ou assets.
- Nenhuma licença, autorização ou conformidade jurídica será declarada sem documento verificável.
- Protótipo técnico, teste headless, benchmark, homologação visual e homologação de gameplay são estados distintos.
- Métricas de renderer precisam ser coletadas no mesmo hardware, cena, resolução e perfil; CI headless não mede desempenho de GPU.
- Multiplayer só pode ser marcado como provado após teste de rede real com servidor autoritativo e cliente(s), além do boot headless.

## Fora do escopo desta execução

- Escolher unilateralmente edição canônica ou afirmar licenciamento de Vampiro: A Máscara.
- Reproduzir regras numéricas ou texto protegido sem fonte e permissão.
- Produzir modelos 3D finais, animações, VFX, áudio ou build distribuível.
- Declarar homologação gráfica sem execução interativa em hardware-alvo.
- Declarar multiplayer pronto sem prova de servidor/cliente e validação de autoridade.
- Fazer merge, encerrar PR, aprovar revisão ou modificar a branch-base.

## Critérios de aceite

- [ ] PR #1 contém política formal de fonte/edição/licenciamento e testes que impedem fechamento silencioso das decisões pendentes.
- [ ] PR #2 apresenta status de engine coerente em README, visão do produto, roadmap e ADR.
- [ ] A documentação não apresenta CI histórica como evidência do HEAD atual.
- [ ] Testes Node e validações Godot executam no HEAD atualizado da PR #2.
- [ ] As pendências que dependem de hardware, assets ou decisão do titular permanecem claramente bloqueadas, sem falsa conclusão.

## Atualização após decisão da direção — 2026-12-24

A direção confirmou V5 como referência canônica interna somente para o domínio Vampiro e determinou que todo conteúdo do VAMPIRE seja original. A decisão está formalizada em ADR-0002 e substitui a regra anterior deste plano que dizia não inferir nem selecionar a edição. Essa escolha não concede licença, afiliação ou autorização de uso de propriedade intelectual de terceiros.

Humanos e Lobisomens usam sistemas originais do VAMPIRE. Revised não integra o cânone operacional. A PR #2 mantém README, visão, roadmap, direção visual e testes coerentes com essa baseline, sem copiar elementos protegidos para conteúdo distribuído.

A PR #1 recebeu o commit cf6b6457b215feab85edffaaf2f5afc221ea2d7d. A CI #65 falhou no teste narrativo por erro de sintaxe em regex; a expressão foi corrigida e a CI #66 passou nesse HEAD. Gates de direitos, homologação narrativa e revisão independente permanecem.
