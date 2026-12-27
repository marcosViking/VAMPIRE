# Roadmap de produção

## Organização por diretorias
1. **Narrativa e Conteúdo:** universo, enredo, baseline V5 para o domínio Vampiro, classes, personagens, ficha original, missões e continuidade.
2. **Arte e Tecnologia Visual:** identidade visual original, visuais de classe, câmeras, gráficos e engine.
3. **Engenharia e Gameplay:** arquitetura, criação funcional de personagem, combate em tempo real, IA, mundo, recursos, progressão, persistência e multiplayer.

## Decisões de produto registradas
- **Referência editorial Vampiro:** V5, somente como baseline interna do domínio Vampiro.
- **Política de conteúdo:** original; Humanos e Lobisomens têm sistemas próprios.
- **Engine oficial:** Godot Engine 4.8, conforme ADR-0001.

A decisão V5/conteúdo original não representa licença, parceria ou afiliação oficial. Direitos de marcas, cenário e elementos identificadores seguem como gate antes de distribuição.

## PRs principais

| PR | Diretoria / escopo | Entrega principal |
|---|---|---|
| **PR 01** | Narrativa e Conteúdo | Base documental, três classes, ficha original e governança de conteúdo original. |
| **PR 02** | Arte e Tecnologia Visual | Direção visual documentada, Godot 4.8 e protótipo de duas câmeras com silhuetas temporárias. |
| **PR 03** | Engenharia e Gameplay | Perfil das classes, combate, inimigo/IA inicial, missão de arena, HUD, progressão e save/load local (fatia 0.2.0 em validação). |
| PR 04 | Personagem jogável | Movimento, controle, animação, colisão, interação e assets finais. |
| PR 05 | Personagens e criaturas | Modelos, rigs, animações e comportamento avançado. |
| PR 06 | Mundo e cenários | Ambientes, exploração, iluminação, navegação e mapas. |
| PR 07 | Combate | Expansão do combate, defesa, dano por tipo, alvos e feedback. |
| PR 08 | Sistemas sobrenaturais | Expansão de poderes vampíricos e sistema original de Lobisomens. |
| PR 09 | Inteligência artificial | NPCs, percepção, decisões, memória, navegação e comportamento tático. |
| PR 10 | Missões e interação | Objetivos, diálogos, escolhas e consequências narrativas. |
| PR 11 | Interface | Criador completo de ficha, menus, HUD e UX final. |
| PR 12 | Progressão | Experiência, melhorias, especializações, itens e desbloqueios. |
| PR 13 | Áudio | Música, efeitos, voz e ambiência original/licenciada. |
| PR 14 | Save e persistência | Migrações, backup, slots, recuperação e persistência online. |
| PR 15 | Multiplayer | Sessões, sincronização, servidores dedicados e autoridade. |
| PR 16 | Qualidade e desempenho | Testes, profiling, otimização e compatibilidade real. |
| PR 17 | Build e publicação | Pipeline, distribuição, assinatura, release e operação. |

## Fase 0 — Fundação
- [x] Estrutura inicial, documentação, templates e CI mínima.
- [ ] Revisão independente dos diffs e CI verde nos HEADs finais.
- [ ] Homologação e autorização explícita para merge.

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
- [x] CI completa no HEAD final incluindo smoke de gameplay e dois clientes ENet.
- [x] Export Windows 0.2.0 e Linux headless smoke-server, manifestos e SHA-256 verificados no HEAD `2635a09fdab708c2913061dde32d41bb5246ea27`.
- [ ] Teste manual em Windows físico e benchmark Mobile/Compatibility no hardware definido.
- [ ] Teste manual em Windows físico.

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
- [x] Exportação Linux headless de um harness ENet dedicado para smoke com dois clientes (não é runtime de jogo multiplayer).
- [ ] Servidor de jogo autoritativo com replicação de personagem/combate, múltiplos clientes de gameplay, autenticação, reconexão, persistência online e segurança de sessão.
- [ ] Benchmark Mobile versus Compatibility na mesma máquina/cena e em hardware-alvo.

## Fase 3 — Produção

Expandir conteúdo, mapas, personagens, facções originais, poderes e sistemas depois de a fatia vertical passar pelos critérios de qualidade e gates de direitos. Os cinco mapas planejados continuam sujeitos a escopo, produção e validação individuais.

## Gates externos que não podem ser marcados como concluídos por código

- Fonte primária V5, edição/errata e localizadores efetivamente usados.
- Avaliação qualificada e autorização para marcas, cenário e elementos de terceiros quando necessárias.
- Homologação editorial da bíblia/ficha/conteúdo original.
- Assinatura de binário e distribuição pública.
- Homologação manual em hardware, benchmark e acessibilidade.
- Revisão independente e autorização explícita para merge.

## Regra de avanço

Uma fase só é concluída com evidência verificável, critérios de aceite atendidos e decisão registrada. Documentação e protótipos não devem ser reportados como funcionalidades de produção.
