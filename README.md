# VAMPIRE — VAMPIRE: DARK WORLD

Repositório de produção do **VAMPIRE – DARK WORLD**, um RPG de ação 3D com câmera isométrica/aérea, planejado para single-player e multiplayer.

> **Estado:** fundação do repositório submetida à revisão pela PR 001. A engine e a arquitetura final de runtime ainda estão em avaliação. Não existe build jogável declarado nesta etapa.

## Visão do produto
Construir um RPG de ação 3D sombrio, com exploração, combate em tempo real, personagens, capacidades sobrenaturais, progressão e um mundo persistente. O planejamento inicial considera cinco mapas, mas a produção de conteúdo em escala começa somente após validar uma fatia vertical.

## Princípios de engenharia
- **Projeto independente:** VAMPIRE possui código, runtime, dados e ciclo de release próprios. Não é uma cópia do MestreRPG nem do PROJECT EARTH.
- **Domínio separado do motor:** regras e contratos do jogo devem permanecer desacoplados da engine sempre que viável.
- **Multiplayer seguro:** o servidor será autoridade para dano, recursos, inventário, progressão e estado persistente quando o multiplayer for implementado.
- **PR como unidade de mudança:** alterações passam por branch, CI, revisão e homologação.
- **Evidência antes de conclusão:** distinguir planejado, implementado, testado e homologado.

## Estrutura
- .github/: CI, templates e governança.
- assets/: fontes e contratos de arte, áudio e conteúdo.
- backend/: serviços autoritativos e persistência, após ADR.
- config/: configurações versionáveis sem segredos.
- docs/: produto, arquitetura, decisões, produção e qualidade.
- game/: cliente 3D e integração com a engine escolhida.
- scripts/: automações e validações.
- tests/: testes de fundação e futuros testes de domínio/integração.
- tools/: ferramentas de desenvolvimento.

## Decisão de engine
Ainda não tomada. Unity, Unreal Engine e Godot permanecem candidatas. Nenhum projeto específico de engine, cena ou dependência de runtime será criado antes da aprovação da ADR-0001.

## Desenvolvimento
Requisitos atuais para validar esta fundação: Node.js 22 ou superior.

    npm test
    npm run validate

A CI executa esses comandos em Pull Requests para main e em pushes para main.

Consulte docs/production/roadmap.md e CONTRIBUTING.md para o fluxo de produção.