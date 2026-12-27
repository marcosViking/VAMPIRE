# Roadmap de produção

## Organização por diretorias

1. **Narrativa e Conteúdo:** universo, baseline V5 para o domínio Vampiro, classes, personagens, ficha original, missões e continuidade.
2. **Arte e Tecnologia Visual:** identidade visual original, visuais de classe, câmeras, gráficos e engine.
3. **Engenharia e Gameplay:** arquitetura, criação funcional da ficha, combate em tempo real, IA, mundo, recursos, progressão, persistência e multiplayer.

## Decisões de produto registradas

- **Referência editorial Vampiro:** V5, somente como baseline interna do domínio Vampiro.
- **Política de conteúdo:** original; Humanos e Lobisomens têm sistemas próprios.
- **Engine oficial:** Godot Engine 4.8, conforme ADR-0001.

A decisão editorial V5/conteúdo original não representa licença, parceria ou afiliação oficial. Direitos de marcas, cenário e elementos identificadores seguem como gate antes de distribuição.

## PRs e marcos de implementação

| Marco | Escopo | Entrega |
|---|---|---|
| PR 01 | Narrativa e Conteúdo | Base documental, três classes, ficha original e governança de conteúdo. GitHub PR #1. |
| PR 02 | Arte e Tecnologia Visual | Direção visual documentada, Godot 4.8 e protótipo de duas câmeras com silhuetas temporárias. GitHub PR #2. |
| PR 03 | Engenharia e Gameplay | Primeira fatia vertical single-player 0.2.0: combate, habilidades, inimigos, missão, HUD, progressão e save/load. Implementação no GitHub PR #4. |
| Base de playtest | Build técnica anterior 0.1.0 | Pipeline e preset Windows usados como base; GitHub PR #3. Não confundir com a fatia 0.2.0. |

## Fase 0 — Fundação

- [x] Estrutura inicial, documentação, templates e CI mínima.
- [ ] Revisão independente dos diffs.
- [ ] Homologação aplicável e autorização explícita para merge.

## Fase 1 — Definição do produto

- [x] Definir V5 como baseline editorial interna para o domínio Vampiro.
- [x] Definir política de conteúdo original e separar os sistemas das três classes.
- [x] Registrar ADR-0002 e governança de fontes/conteúdo original.
- [ ] Inventariar a fonte primária V5 efetivamente consultada, versão/errata e localizadores.
- [ ] Avaliar direitos de marcas, cenário e elementos identificadores antes de distribuição.
- [ ] Homologar a Bíblia Narrativa, ficha e catálogos originais.
- [ ] Fechar direção visual final para classes, personagens e transformações.
- [x] Selecionar Godot Engine 4.8 e registrar decisão aprovada.
- [ ] Definir plataformas, requisitos mínimos e orçamento de desempenho em hardware.
- [x] Implementar e testar tecnicamente as duas perspectivas no mesmo personagem.
- [x] Criar silhuetas procedurais placeholder para as três classes.
- [ ] Homologar visualmente enquadramento, legibilidade, animações e controles.

## Protótipo técnico Godot 4.8

- [x] Projeto Godot 4.8 e importação headless reproduzível.
- [x] Uma entidade com câmera isométrica e primeira pessoa.
- [x] Alternância e movimento básico.
- [x] CI de importação, câmeras, movimento, boot e ENet local.
- [ ] Inspeção visual em ambiente gráfico e homologação de controles.
- [ ] Benchmark Mobile versus Compatibility no hardware-alvo.

## Fatia vertical 0.2.0

- [x] Perfis de Humano, Vampiro e Lobisomem com atributos e recurso.
- [x] Ataque básico com alcance e cooldown.
- [x] Uma habilidade original com custo por classe.
- [x] Inimigo inicial com perseguição, ataque e morte.
- [x] Missão curta de arena com três alvos.
- [x] XP, nível e recompensa por conclusão.
- [x] HUD e painel de ficha com status/atributos.
- [x] Save/load local com schema e validação.
- [x] CI headless de gameplay, câmeras, boot e dois clientes ENet na PR #4.
- [x] Export Windows e Linux smoke-server, com manifesto e SHA-256 verificados na pipeline.
- [ ] Teste interativo em Windows físico.
- [ ] Inspeção visual, benchmark Mobile/Compatibility e homologação de controles.
- [ ] Revisão independente da PR #4 e autorização para merge.

## Campanha dos cinco territórios — branch feat/campaign-five-maps

- [x] Estruturar cinco capítulos, cinco regiões e quinze missões originais.
- [x] Gerar cinco mapas 3D greybox com geometria, landmarks, paletas e colisões próprias.
- [x] Integrar encontros escalonados, recompensas de XP, chefes greybox e avanço manual.
- [x] Persistir o progresso da campanha em arquivo separado do personagem, com schema validado.
- [x] Testes estáticos e integração Godot headless para catálogo, mapas, progressão e save/load.
- [ ] Revisão independente, teste visual interativo e aprovação de gameplay.
- [ ] Substituir greybox por arte final, desenvolver IA/padrões exclusivos para chefes e conteúdo narrativo interativo.

## Visual Alpha 0.3.0 — primeira passagem

- [x] Estabelecer o kit reutilizável de materiais, geometria arquitetônica e iluminação gótica procedural.
- [x] Reconstruir a Cidade Velha como primeira região demonstrativa.
- [x] Dar identidade visual mais detalhada às três classes, com view models de primeira pessoa.
- [x] Redesenhar a Sentinela Corrompida e apresentar visualmente o estado feral do Lobisomem.
- [x] Adicionar teste de apresentação visual à CI e ao pipeline de build.
- [ ] Produzir e integrar modelos 3D finais, rigs e animações esqueléticas.
- [ ] Levar o mesmo nível de acabamento às outras quatro regiões.
- [ ] Fazer inspeção gráfica manual, benchmark e homologação em hardware-alvo.

## Fase 2 — Expansão da fatia vertical

- [ ] Criador completo de ficha para cada classe e validação editorial.
- [ ] Inventário, armas/equipamentos e itens.
- [ ] Combate expandido: bloqueio, esquiva, dano por tipo, alvos, feedback e balanceamento.
- [ ] Poderes adicionais, progressão e transformação avançada.
- [ ] IA com navegação, percepção, estados e tática.
- [ ] Uma área representativa com interação, NPCs, diálogos e consequências.
- [ ] Missões narrativas, escolhas, objetivos e recompensas.
- [ ] Modelos, rigs, animações, roupas, VFX e áudio finais.
- [ ] Save slots, backup e migração de schema.
- [x] Harness Linux de transporte ENet para smoke com dois clientes (não é runtime de jogo multiplayer).
- [ ] Servidor de jogo autoritativo com replicação de personagem/combate, múltiplos clientes de gameplay, autenticação, reconexão, persistência online e segurança de sessão.
- [ ] Benchmark Mobile versus Compatibility na mesma máquina/cena e em hardware-alvo.

## Fase 3 — Produção

Expandir conteúdo, mapas, personagens, facções originais, poderes e sistemas depois de a fatia vertical passar pelos critérios de qualidade e gates de direitos. Os cinco mapas foram prototipados em greybox na branch `feat/campaign-five-maps`; produção de arte final, conteúdo interativo e validação individual continuam pendentes.

## Gates externos que não podem ser marcados como concluídos por código

- Fonte primária V5, edição/errata e localizadores efetivamente usados.
- Avaliação qualificada e autorização para marcas, cenário e elementos de terceiros quando necessárias.
- Homologação editorial da bíblia/ficha/conteúdo original.
- Assinatura de binário e distribuição pública.
- Homologação manual em hardware, benchmark e acessibilidade.
- Revisão independente e autorização explícita para merge.

## Regra de avanço

Uma fase só é concluída com evidência verificável, critérios de aceite atendidos e decisão registrada. Documentação e protótipos não devem ser reportados como funcionalidades de produção.
