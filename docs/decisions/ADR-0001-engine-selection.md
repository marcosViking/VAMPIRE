# ADR-0001 — Seleção da engine 3D

- **Status:** Em avaliação — nenhuma engine escolhida.
- **Data:** 2026-12-23
- **Responsáveis:** Direção do projeto VAMPIRE
- **PR de decisão:** PR 02 — Direção Visual, Câmeras e Engine.

## Contexto

VAMPIRE — DARK WORLD é um RPG de ação e horror sobrenatural 3D, com três classes (Humanos, Vampiros e Lobisomens) e duas perspectivas para o mesmo jogo:

1. Câmera isométrica/aérea, inspirada na perspectiva de Diablo II.
2. Câmera em primeira pessoa, inspirada somente no enquadramento de Counter-Strike.

A classe Humano utiliza armas e equipamentos. Vampiros e Lobisomens utilizam magia e poderes sobrenaturais. A perspectiva em primeira pessoa não transforma o produto em um shooter e não altera a identidade de combate.

A engine precisa suportar um personagem persistente apresentado nas duas câmeras, animação de corpo inteiro e recursos de primeira pessoa, personalização detalhada, identidade visual dos clãs, transformações, efeitos sobrenaturais, ambientes de horror, ferramentas de conteúdo e caminho técnico para multiplayer.

A escolha afeta renderização, animação, pipeline de assets, física, input, câmera, rede, builds, licenciamento, custo, hardware e capacidade da equipe.

## Candidatas

| Critério | Unity | Unreal Engine | Godot |
|---|---|---|---|
| Ação 3D e câmera isométrica | Deve ser prototipada | Deve ser prototipada | Deve ser prototipada |
| Primeira pessoa no mesmo personagem | Deve ser prototipada | Deve ser prototipada | Deve ser prototipada |
| Animação e personalização 3D | Avaliar pipeline | Avaliar pipeline | Avaliar pipeline |
| Iluminação e atmosfera de horror | Benchmark comum | Benchmark comum | Benchmark comum |
| Efeitos sobrenaturais | Benchmark comum | Benchmark comum | Benchmark comum |
| Multiplayer/servidor dedicado | Validar solução e custo | Validar replicação e servidor | Validar APIs e escala |
| Ferramentas e produtividade | Avaliar equipe | Avaliar equipe | Avaliar equipe |
| Licença e custo | Verificar termos vigentes | Verificar termos vigentes | Verificar licença e custos de distribuição de dependências |
| Exportação e plataformas | Validar alvos | Validar alvos | Validar alvos |

Esta tabela não é ranking nem decisão. Afirmações comparativas só serão preenchidas após protótipos e pesquisa atual com fontes oficiais.

## Plano de prototipagem comparável

Cada candidata deverá receber o mesmo escopo e critérios:

1. Um ambiente urbano/noturno compacto com geometria, iluminação, obstáculos e navegação.
2. Um personagem representativo, com corpo inteiro, rig, roupas em camadas e animação.
3. Câmera isométrica com movimento, enquadramento, zoom e leitura de combate.
4. Câmera em primeira pessoa com mãos/itens, movimento, interação e opções de conforto.
5. Troca entre câmeras usando o mesmo personagem, sem duplicar nem redefinir estado.
6. Um Humano usando arma, um Vampiro ativando poder sobrenatural e um Lobisomem usando poder/transformação.
7. Efeitos visuais e animações legíveis nas duas perspectivas.
8. Testes de desempenho, memória, carregamento, ferramentas de conteúdo e build.
9. Prova inicial de integração com o caminho de multiplayer/servidor autoritativo, sem antecipar a arquitetura final.

## Critérios de avaliação

- Qualidade e consistência das duas câmeras.
- Continuidade do personagem entre modelo de corpo inteiro e apresentação em primeira pessoa.
- Qualidade de animação, rig, materiais, iluminação e VFX.
- Legibilidade de combate e exploração.
- Ferramentas de personalização de personagem e variação de clãs.
- Desempenho no hardware mínimo que vier a ser definido.
- Pipeline de importação, versionamento e colaboração de assets.
- Caminho para multiplayer e execução autoritativa no servidor.
- Facilidade de teste automatizado, depuração e CI.
- Curva de aprendizado e produtividade da equipe.
- Licenciamento, custos e restrições comerciais na data da decisão.

## Decisão

**Ainda não tomada.** Nenhuma candidata deve ser declarada vencedora antes da execução de protótipos equivalentes, comparação documentada e aprovação explícita da direção.

## Consequências enquanto a decisão estiver pendente

- A fundação permanece independente de engine.
- Não criar cenas, projetos ou dependências específicas de uma candidata no produto principal.
- Protótipos descartáveis podem ser desenvolvidos em branches isoladas e identificadas.
- Contratos de personagem, ficha, recursos e gameplay devem permanecer independentes da engine sempre que viável.
- Após a decisão, atualizar README, arquitetura, CI e estrutura do cliente em PR aprovada.

## Critérios de aceite da ADR

- [ ] Comparação com fontes oficiais atuais das versões avaliadas.
- [ ] Protótipos comparáveis das duas câmeras nas três classes.
- [ ] Teste de importação de personagem, rig, roupas e animações.
- [ ] Teste de transformação e VFX sobrenaturais.
- [ ] Benchmark de cenário, câmera, locomoção, iluminação e desempenho.
- [ ] Teste inicial de rede ou servidor dedicado.
- [ ] Verificação de plataformas, hardware, licenciamento e distribuição.
- [ ] Relatório de trade-offs, custo e produtividade.
- [ ] Aprovação explícita da direção do projeto.
