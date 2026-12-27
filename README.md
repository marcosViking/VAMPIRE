# VAMPIRE — DARK WORLD

Repositório de produção do **VAMPIRE — DARK WORLD**, um RPG de ação e horror sobrenatural 3D. V5 é a referência canônica interna para o domínio Vampiro; o conteúdo narrativo, regras de ação em tempo real, interface e assets produzidos pelo projeto devem ser originais.

> **Estado:** documentação de produto e fundação do repositório em revisão pela PR 01. A seleção editorial V5 e a política de conteúdo original estão registradas na ADR-0002. Isso não declara licença, parceria ou afiliação oficial; a avaliação de direitos de elementos de terceiros continua pendente.

## Identidade do jogo

O jogador poderá criar uma das três classes:

- **Humanos:** combate com armas, equipamentos e competências próprias.
- **Vampiros:** capacidades sobrenaturais com V5 como baseline interna de pesquisa e adaptação original.
- **Lobisomens:** poderes e transformações de um sistema original do VAMPIRE.

O jogo terá duas perspectivas para o mesmo personagem e mundo:
- Câmera isométrica/aérea.
- Câmera em primeira pessoa.

Classe e câmera são escolhas independentes. Alternar perspectivas não cria personagem, ficha, inventário ou progressão paralelos.

## Criação de personagem

A criação será detalhada e usará uma ficha original organizada no formato Storyteller, com conceito, atributos, habilidades, antecedentes, vantagens, defeitos, aparência, história e seções específicas por classe. Não será copiada ficha oficial, arte, texto ou layout publicado.

Consulte:
- docs/narrative/universe-and-classes.md
- docs/narrative/character-creation-storyteller.md
- docs/narrative/source-and-edition-governance.md
- docs/decisions/ADR-0002-narrative-baseline.md

## Princípios de engenharia

- **Projeto independente:** VAMPIRE possui código, runtime, dados e ciclo de release próprios.
- **Conteúdo original:** narrativa, personagens, diálogos, missões, locais, regras de ação em tempo real e assets devem ser criados pelo projeto.
- **Domínio separado:** Vampiros usam V5 como referência interna; Humanos e Lobisomens usam sistemas originais.
- **Uma ficha, duas câmeras:** perspectiva não cria personagens ou estados paralelos.
- **Multiplayer seguro:** o servidor valida dano, recursos, inventário, progressão e estado persistente.
- **PR como unidade de mudança:** alterações passam por branch, CI, revisão e homologação.
- **Evidência antes de conclusão:** distinguir planejado, especificado, implementado, testado e homologado.

## Estrutura

- .github/: CI, templates e governança.
- assets/: fontes e contratos de arte, áudio e conteúdo.
- backend/: serviços autoritativos e persistência, após ADR.
- config/: configurações versionáveis sem segredos.
- docs/: produto, narrativa, visual, arquitetura, decisões, produção e qualidade.
- game/: cliente 3D e integração com a engine.
- scripts/: automações e validações.
- tests/: testes de fundação e domínio.
- tools/: ferramentas de desenvolvimento.

## Decisões de produto

- Referência narrativa: V5 para o domínio Vampiro.
- Política de conteúdo: original.
- Humanos e Lobisomens: sistemas originais do VAMPIRE.
- Engine: definida separadamente na PR 02; conferir ADR-0001 na branch correspondente.

## Desenvolvimento

Requisitos atuais para validar esta fundação: Node.js 22 ou superior.

    npm test
    npm run validate

A CI executa esses comandos em Pull Requests e em pushes para a branch principal.

Consulte docs/production/roadmap.md, docs/production/PR-001.md e CONTRIBUTING.md para o fluxo de produção.
