# VAMPIRE — DARK WORLD

Repositório de produção do **VAMPIRE — DARK WORLD**, um RPG de ação e horror sobrenatural 3D baseado em **Vampiro: A Máscara / Mundo das Trevas**, sujeito à definição formal da edição de referência e à confirmação de licenciamento.

> **Estado:** documentação de produto, narrativa e direção visual em evolução. **Engine oficial: Godot Engine 4.8**, conforme ADR-0001. O repositório inclui um protótipo técnico mínimo de movimento e duas câmeras; ele ainda não representa uma fatia vertical completa nem um build de produção.

## Identidade do jogo

O jogador poderá criar uma das três classes:

- **Humanos:** combate com armas e equipamentos.
- **Vampiros:** magia, Disciplinas e poderes sobrenaturais vampíricos.
- **Lobisomens:** magia, dons, poderes sobrenaturais e transformações.

O jogo terá duas perspectivas para o mesmo personagem e mundo:
- Câmera isométrica/aérea, inspirada na perspectiva de Diablo II.
- Câmera em primeira pessoa, inspirada somente no enquadramento de Counter-Strike.

A referência de Counter-Strike é apenas a perspectiva. VAMPIRE não é definido como shooter. Classe e câmera são escolhas independentes.

## Criação de personagem

A criação será detalhada e usará uma ficha no formato Storyteller, com conceito, identidade, atributos, Talentos, Perícias, Conhecimentos, antecedentes, vantagens, defeitos, aparência, história e seções específicas de cada classe.

Consulte:
- docs/narrative/universe-and-classes.md
- docs/narrative/character-creation-storyteller.md

## Princípios de engenharia

- **Engine oficial:** Godot Engine 4.8, registrada na ADR-0001.
- **Projeto independente:** VAMPIRE possui código, runtime, dados e ciclo de release próprios. Não é uma cópia do MestreRPG nem do PROJECT EARTH.
- **Domínio separado do motor:** regras e contratos do jogo devem permanecer desacoplados da engine sempre que viável.
- **Uma ficha, duas câmeras:** perspectiva não cria personagem, ficha, inventário ou progressão paralelos.
- **Multiplayer seguro:** o servidor será autoridade para dano, recursos, inventário, progressão e estado persistente quando o multiplayer for implementado.
- **PR como unidade de mudança:** alterações passam por branch, CI, revisão e homologação.
- **Evidência antes de conclusão:** distinguir planejado, especificado, implementado, testado e homologado.

## Estrutura

- .github/: CI, templates e governança.
- assets/: fontes e contratos de arte, áudio e conteúdo.
- backend/: serviços autoritativos e persistência, após ADR.
- config/: configurações versionáveis sem segredos.
- docs/: produto, narrativa, visual, arquitetura, decisões, produção e qualidade.
- game/: cliente 3D Godot 4.8.
- scripts/: automações e validações.
- tests/: testes de fundação e futuros testes de domínio/integração.
- tools/: ferramentas de desenvolvimento.

## Engine e versão

A engine oficial é **Godot Engine 4.8**. A decisão está registrada em `docs/decisions/ADR-0001-engine-selection.md`. O projeto Godot e o protótipo inicial de duas câmeras já estão versionados e cobertos por testes headless na CI. Benchmark, conteúdo de gameplay, animações e validação multiplayer ainda precisam ser entregues e homologados.

## Desenvolvimento

Requisitos atuais para validar a fundação: Node.js 22 ou superior.

    npm test
    npm run validate

A CI executa esses comandos em Pull Requests e em pushes para `main`, instala Godot 4.8 e valida importação, alternância das câmeras, movimento e inicialização headless.

Para abrir o protótipo:
```bash
godot --editor --path game
godot --path game
```

Para executar o teste técnico:
```bash
godot --headless --path game --script res://tests/dual_camera_smoke_test.gd
```

Consulte docs/production/roadmap.md, docs/production/PR-001.md e CONTRIBUTING.md para o fluxo de produção.
