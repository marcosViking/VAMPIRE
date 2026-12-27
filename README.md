# VAMPIRE — DARK WORLD

Repositório de produção do **VAMPIRE — DARK WORLD**, um RPG de ação e horror sobrenatural 3D. **V5 é a referência canônica interna somente para o domínio Vampiro**; o conteúdo narrativo, as regras de ação em tempo real, a interface e os assets produzidos pelo projeto são originais.

> A decisão editorial está registrada na ADR-0002. Ela não declara licença, parceria ou afiliação oficial. Direitos de marcas, cenário e demais elementos de terceiros continuam sujeitos a avaliação antes de qualquer distribuição.

## Identidade do jogo

O jogador poderá criar uma das três classes:

- **Humanos:** combate com armas, equipamentos e competências próprias do VAMPIRE.
- **Vampiros:** capacidades sobrenaturais; V5 é baseline interna de pesquisa, com regras e adaptação de ação em tempo real originais.
- **Lobisomens:** poderes, transformação, progressão e sistema originais do VAMPIRE; V5 não fornece suas regras.

O jogo terá duas perspectivas para o mesmo personagem e mundo:
- Câmera isométrica/aérea.
- Câmera em primeira pessoa.

Classe e câmera são escolhas independentes. Alternar perspectivas não cria personagem, ficha, inventário ou progressão paralelos.

## Playtest 0.1.0

A branch `release/playtest-0.1.0` prepara a primeira build experimental de Windows x86_64. O pacote é gerado pela GitHub Actions após validar a estrutura, os testes Node.js, o projeto Godot 4.8, as duas câmeras, o movimento, a inicialização da cena e o smoke test ENet.

O executável é uma **prova técnica**, não uma demo de gameplay completa. Ele contém uma arena geométrica, um personagem lógico, duas câmeras e três silhuetas procedurais provisórias. Não contém combate, poderes, ficha funcional, inimigos, IA, progressão, salvamento ou multiplayer de produção.

Instruções de teste, controles, limites e canal de feedback: [Playtest 0.1.0](docs/playtesting/PLAYTEST-0.1.0.md). A build fica disponível como artefato temporário na execução [Playtest Build](https://github.com/marcosViking/VAMPIRE/actions/workflows/playtest-build.yml).

## Criação de personagem

A criação será detalhada e usará uma ficha original organizada no formato Storyteller. A estrutura funcional pode agrupar conceito, atributos, habilidades, antecedentes, vantagens, defeitos, aparência, história e seções por classe; interface, textos, layout e arte serão próprios. Não copiar ficha oficial ou listas protegidas.

Consulte:
- docs/narrative/universe-and-classes.md
- docs/narrative/character-creation-storyteller.md
- docs/narrative/source-and-edition-governance.md
- docs/decisions/ADR-0002-narrative-baseline.md

## Princípios de engenharia

- **Engine oficial:** Godot Engine 4.8, registrada na ADR-0001.
- **Conteúdo original:** narrativa, personagens, diálogos, missões, locais, regras de ação em tempo real e assets criados pelo projeto.
- **Domínio separado:** V5 é referência interna somente para Vampiros; Humanos e Lobisomens usam sistemas originais.
- **Uma ficha, duas câmeras:** perspectiva não cria personagens ou estados paralelos.
- **Multiplayer seguro:** o servidor valida dano, recursos, inventário, progressão e estado persistente.
- **Evidência antes de conclusão:** distinguir especificado, implementado, testado e homologado.

## Estrutura

- .github/: CI, templates e governança.
- assets/: fontes e contratos de arte, áudio e conteúdo.
- backend/: serviços autoritativos e persistência, após ADR.
- config/: configurações versionáveis sem segredos.
- docs/: produto, narrativa, visual, arquitetura, decisões, produção e qualidade.
- game/: cliente 3D Godot 4.8.
- scripts/: automações e validações.
- tests/: testes de fundação e domínio.
- tools/: ferramentas de desenvolvimento.

## Engine e versão

A engine oficial é **Godot Engine 4.8**. A decisão está registrada em docs/decisions/ADR-0001-engine-selection.md. O projeto Godot e o protótipo inicial de duas câmeras estão versionados e cobertos por testes headless na CI. Benchmark, conteúdo de gameplay, animações e validação multiplayer de produção permanecem pendentes.

## Desenvolvimento

Requisitos atuais: Node.js 22 ou superior.

    npm test
    npm run validate

A CI executa esses comandos em Pull Requests e em pushes para main, instala Godot 4.8 e valida importação, alternância das câmeras, movimento e inicialização headless.

Para abrir o protótipo:
    godot --editor --path game
    godot --path game

Consulte docs/production/roadmap.md, docs/production/PR-001.md, docs/production/PR-002.md e CONTRIBUTING.md.
