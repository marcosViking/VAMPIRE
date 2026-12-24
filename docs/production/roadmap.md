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
| **PR 01** | Narrativa e Conteúdo | Base documental, três classes, ficha original em formato Storyteller, decisão editorial V5 para domínio Vampiro e governança de conteúdo original. |
| **PR 02** | Arte e Tecnologia Visual | Direção visual documentada, Godot 4.8 e protótipo inicial de duas câmeras com silhuetas temporárias das três classes. |
| **PR 03** | Engenharia e Gameplay | Arquitetura do jogo, contratos de domínio, criação funcional da ficha, fundação do projeto Godot e runtime. |
| PR 04 | Personagem jogável | Controle, locomoção, animação, colisão e interação. |
| PR 05 | Personagens e criaturas | Modelos, rigs, animações e comportamentos visuais. |
| PR 06 | Mundo e cenários | Ambientes, exploração, iluminação, navegação e conteúdo espacial. |
| PR 07 | Combate | Resolução em tempo real, armas humanas, defesa, dano, alvo e feedback. |
| PR 08 | Sistemas sobrenaturais | Poderes vampíricos adaptados e sistema original de Lobisomens, conforme decisões e direitos. |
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
- [ ] Revisão independente do diff e CI verde no HEAD exato.
- [ ] Homologação e autorização explícita para merge.

## Fase 1 — Definição do produto
- [x] Definir V5 como baseline editorial interna para o domínio Vampiro.
- [x] Definir política de conteúdo original e separar os sistemas das três classes.
- [x] Registrar ADR-0002 e governança de fontes/conteúdo original.
- [ ] Inventariar a fonte primária V5 efetivamente consultada, versão/errata e localizadores.
- [ ] Avaliar direitos de marcas, cenário e elementos identificadores antes de distribuição.
- [ ] Homologar a Bíblia Narrativa, ficha e catálogos originais.
- [ ] Fechar direção visual inicial para classes e transformações.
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
- [ ] Arsenal humano, primeiro poder vampírico adaptado e primeiro poder de Lobisomem original.
- [ ] Provar a leitura/controle nas duas perspectivas, sem duplicar estado.
- [ ] UI mínima, salvamento e recuperação de progresso.
- [x] Prova inicial ENet cliente-servidor em processos Godot headless, com rejeição de entrada inválida e replicação de estado autoritativo.
- [ ] Exportação de servidor dedicado, múltiplos clientes, reconexão, perda de pacotes e persistência multiplayer.

## Fase 3 — Produção

Expandir conteúdo, mapas, personagens, clãs/facções próprias, poderes e sistemas após a fatia vertical cumprir critérios de qualidade e os gates de direitos aplicáveis. O planejamento de cinco mapas permanece sujeito a validação e entrega independente.

## Regra de avanço

Uma fase só é concluída com evidência verificável, critérios de aceite atendidos e decisão registrada. Documentação e protótipos não devem ser reportados como funcionalidades de jogo implementadas.
