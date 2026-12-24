# Roadmap de produção

## Organização por diretorias
1. **Narrativa e Conteúdo:** universo, enredo, cânone, classes, clãs, personagens, ficha Storyteller, missões e continuidade.
2. **Arte e Tecnologia Visual:** identidade visual, visuais de clãs, personagem/avatar, transformações, câmeras, gráficos e engine.
3. **Engenharia e Gameplay:** arquitetura, criação funcional de personagem, combate em tempo real, IA, mundo, recursos, progressão, persistência e multiplayer.

## Engine oficial
**Godot Engine 4.8**, selecionada e aprovada em 2026-12-23, conforme ADR-0001. Os protótipos e a implementação do cliente VAMPIRE devem usar essa versão como base. O protótipo começa com renderer Mobile e mede Compatibility para hardware mais antigo; Forward+ será considerado somente se houver necessidade visual comprovada.

## PRs principais

| PR | Diretoria / escopo | Entrega principal |
|---|---|---|
| **PR 01** | Narrativa e Conteúdo | Bíblia do universo, três classes, cânone/edição de referência, criação detalhada com ficha Storyteller, personagens, facções e narrativa. |
| **PR 02** | Arte e Tecnologia Visual | Direção visual documentada, Godot 4.8 e protótipo inicial de duas câmeras com silhuetas temporárias das três classes. Assets finais, rig/animação, inspeção gráfica e multiplayer de produção ficam nos marcos posteriores. |
| **PR 03** | Engenharia e Gameplay | Arquitetura do jogo, contratos de domínio, criação funcional da ficha, fundação do projeto Godot e runtime. |
| PR 04 | Personagem jogável | Controle, locomoção, animação, colisão e interação. |
| PR 05 | Personagens e criaturas | Modelos, rigs, animações e comportamentos visuais. |
| PR 06 | Mundo e cenários | Ambientes, exploração, iluminação, navegação e conteúdo espacial. |
| PR 07 | Combate | Resolução em tempo real, armas humanas, defesa, dano, alvo e feedback. |
| PR 08 | Sistemas sobrenaturais | Disciplinas vampíricas, dons/magia de Lobisomens, transformações e recursos específicos. |
| PR 09 | Inteligência artificial | NPCs, percepção, decisões, memória e comportamento. |
| PR 10 | Missões e interação | Objetivos, diálogos, escolhas e consequências. |
| PR 11 | Interface | HUD, menus, ficha e experiência de criação. |
| PR 12 | Progressão | Experiência, melhorias, especializações e desbloqueios. |
| PR 13 | Áudio | Música, efeitos, voz e ambiência. |
| PR 14 | Save e persistência | Salvamento, carregamento, versões e recuperação. |
| PR 15 | Multiplayer | Sessões, sincronização e autoridade de servidor. |
| PR 16 | Qualidade e desempenho | Testes, profiling, otimização e compatibilidade. |
| PR 17 | Build e publicação | Pipeline, distribuição, release e operação. |

## Fase 0 — Fundação
- [x] Estrutura inicial do repositório, documentação, templates e CI mínima.
- [ ] Revisão do diff e CI remota verde no HEAD.
- [ ] Homologação e autorização explícita para merge.

## Fase 1 — Definição do produto
- [ ] Fechar a edição/fonte principal de referência e política de compatibilidade.
- [ ] Fechar a Bíblia Narrativa e os catálogos de classe rastreáveis.
- [ ] Fechar a ficha Storyteller conceitual e seus critérios de aceite.
- [ ] Fechar direção visual inicial para clãs, classes e transformações.
- [x] Selecionar Godot Engine 4.8 e registrar decisão aprovada na ADR-0001.
- [ ] Definir plataformas, requisitos mínimos e orçamento de desempenho.
- [x] Implementar e validar tecnicamente as duas perspectivas em protótipo Godot no mesmo personagem.
- [x] Criar silhuetas procedurais placeholder para as três classes e validar alternância automatizada.
- [ ] Homologar visualmente enquadramento, legibilidade, animações e controles nas duas perspectivas.

## Protótipo técnico Godot 4.8 — PR 02

- [x] Versionar projeto Godot 4.8 e fixar a versão de validação.
- [x] Implementar uma entidade CharacterBody3D com câmera isométrica ortogonal e câmera em primeira pessoa.
- [x] Implementar alternância de perspectiva e movimento básico sem duplicar o personagem.
- [x] Adicionar smoke test headless e inicialização da cena ao CI; o workflow valida o SHA exato de cada atualização e seu estado atual deve ser consultado nos checks da PR.
- [ ] Fazer inspeção visual em ambiente gráfico e homologar enquadramento/controles.
- [ ] Benchmark Mobile versus Compatibility em hardware-alvo.

## Fase 2 — Arquitetura e fatia vertical
- [x] Estrutura versionada do projeto Godot 4.8 e importação headless reproduzível em CI.
- [ ] Pipeline de export/build distribuível e templates de exportação homologados.
- [ ] Contratos de domínio independentes de engine para personagem, atributos, habilidades, poderes e recursos.
- [ ] Criação funcional de uma ficha completa de cada classe.
- [ ] Uma área representativa com movimento, colisões e interação.
- [ ] Primeiro inimigo/NPC e combate em tempo real.
- [ ] Arsenal humano, primeiro Poder vampírico e primeiro poder de Lobisomem, conforme fontes aprovadas.
- [ ] Provar a leitura/controle nas duas perspectivas, sem duplicar estado.
- [ ] UI mínima, salvamento e recuperação de progresso.
- [x] Prova inicial ENet cliente-servidor em processos Godot headless, com rejeição de entrada inválida e replicação de estado autoritativo.
- [ ] Exportação de servidor dedicado, múltiplos clientes, reconexão, perda de pacotes e persistência multiplayer.

## Fase 3 — Produção
Expandir conteúdo, mapas, personagens, clãs, poderes e sistemas após a fatia vertical cumprir critérios de qualidade. O planejamento de cinco mapas permanece sujeito a validação e entrega independente.

## Regra de avanço
Uma fase só é concluída com evidência verificável, critérios de aceite atendidos e decisão registrada. Documentação e protótipos não devem ser reportados como funcionalidades de jogo implementadas.
