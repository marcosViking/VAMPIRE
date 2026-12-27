# VAMPIRE — DARK WORLD

Repositório de produção do **VAMPIRE — DARK WORLD**, um RPG de ação e horror sobrenatural 3D. **V5 é a referência canônica interna somente para o domínio Vampiro**; o conteúdo narrativo, as regras de ação em tempo real, a interface e os assets produzidos pelo projeto são originais.

> A decisão editorial está registrada na ADR-0002. Ela não declara licença, parceria ou afiliação oficial. Direitos de marcas, cenário e demais elementos de terceiros continuam sujeitos a avaliação antes de qualquer distribuição.

## Identidade do jogo

O projeto possui três classes com regras próprias:
- **Humanos:** armas, equipamentos e competências originais do VAMPIRE.
- **Vampiros:** capacidades sobrenaturais; V5 é baseline interna de pesquisa, com adaptação de ação em tempo real original.
- **Lobisomens:** poderes e transformação de um sistema original; V5 não fornece suas regras.

O jogador usa duas perspectivas no mesmo personagem e mundo:
- Câmera isométrica/aérea.
- Câmera em primeira pessoa.

Classe e câmera são escolhas independentes. Alternar perspectivas não cria personagem, ficha, inventário ou progressão paralelos.

## Visual Alpha 0.3.0 — reconstrução da primeira fatia vertical

A branch `feat/visual-vertical-slice-0.3.0` prepara a reconstrução visual experimental Windows x86_64. A fatia vertical inclui:
- perfil/atributos e recurso próprios para as três classes;
- ataque básico e uma habilidade ativa original por classe;
- três Sentinelas Corrompidas com perseguição, ataque, vida e morte;
- missão local de eliminação, XP e evolução de nível;
- HUD e ficha com vida, recurso, XP e atributos;
- save/load local versionado;
- duas câmeras no mesmo personagem lógico.
- Cidade Velha de Santa Bruma com catedral, torres, rosácea, portão ogival, casas, lampiões, fonte e cemitério.
- Materiais procedurais de pedra/paralelepípedo, metal escurecido, tecido e vitrais; céu noturno, lua e névoa.
- Avatares de classe com apresentação própria em terceira e primeira pessoa; Sentinela Corrompida redesenhada.

Humano usa Disparo Tático; Vampiro usa Toque Predatório; Lobisomem usa Ruptura Feral. O objetivo de teste é derrotar os três inimigos e salvar/retomar o personagem.

A build é uma versão experimental de gameplay, não uma demo comercial nem multiplayer de produção. Ainda faltam modelos/rigs/animações/áudio finais, inventário/equipamentos, narrativa e mapas completos, IA avançada, servidor dedicado/contas/matchmaking, benchmark e homologação em hardware. Veja o [guia Playtest 0.3.0](docs/playtesting/PLAYTEST-0.3.0.md).

## Campanha — cinco territórios

A linha de campanha em `feat/campaign-five-maps` adiciona cinco capítulos, cinco regiões greybox e quinze missões. Cada capítulo termina com um confronto de chefe baseado no arquétipo de Sentinela escalonado. A conclusão é salva separadamente em `user://saves/campaign.cfg`; pressione ENTER após cumprir o objetivo para carregar a missão seguinte. O conteúdo atual é um loop de combate/eliminação e os mapas usam geometria procedural temporária, não arte final. Consulte [Campanha dos Cinco Territórios](docs/campaign/CAMPAIGN-15-MISSIONS.md).

## Criação de personagem

A criação completa seguirá ficha original organizada no formato Storyteller: conceito, atributos, habilidades, antecedentes, vantagens/defeitos, aparência, história e seções por classe. O painel de ficha 0.3.0 é um status funcional inicial, não o criador completo.

Consulte:
- docs/narrative/universe-and-classes.md
- docs/narrative/character-creation-storyteller.md
- docs/narrative/source-and-edition-governance.md
- docs/decisions/ADR-0002-narrative-baseline.md

## Princípios de engenharia

- **Engine oficial:** Godot Engine 4.8, registrada na ADR-0001.
- **Conteúdo original:** narrativa, personagens, diálogos, missões, locais, regras e assets criados pelo projeto.
- **Domínio separado:** V5 é referência interna somente para Vampiros; Humanos e Lobisomens usam sistemas originais.
- **Uma ficha, duas câmeras:** perspectiva não cria personagens ou estados paralelos.
- **Multiplayer seguro:** o servidor deve validar dano, recursos, inventário, progressão e estado persistente; a fatia 0.3.0 ainda é single-player local.
- **Evidência antes de conclusão:** distinguir especificado, implementado, testado e homologado.

## Desenvolvimento

Requisitos: Node.js 22 ou superior e Godot Engine 4.8.0.

    npm run validate
    npm test
    godot --editor --path game
    godot --path game

Testes headless:
    godot --headless --path game --script res://tests/dual_camera_smoke_test.gd
    godot --headless --path game --script res://tests/visual_presentation_test.gd
    godot --headless --path game --script res://tests/gameplay_vertical_slice_test.gd
    bash game/tests/run_network_smoke.sh

A CI executa validação estrutural, testes Node, importação Godot, smoke de câmera/movimento, smoke visual do cenário e personagens, smoke de gameplay, boot da cena e prova local ENet.

Consulte docs/visual/VISUAL-PASS-0.3.0.md, docs/production/roadmap.md, docs/production/PR-001.md, docs/production/PR-002.md, docs/production/PR-003.md e CONTRIBUTING.md.
