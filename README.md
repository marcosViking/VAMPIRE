# VAMPIRE — DARK WORLD

Repositório de produção do **VAMPIRE — DARK WORLD**, um RPG de ação e horror sobrenatural 3D. **Unreal Engine 5.9 é a engine oficial**, conforme ADR-0001. V5 é a referência canônica interna somente para o domínio Vampiro; narrativa, regras em tempo real, interface e assets desenvolvidos para o jogo são originais.

> A decisão editorial está registrada na ADR-0002. Ela não declara licença, parceria ou afiliação oficial. Direitos de marcas, cenário e elementos de terceiros continuam sujeitos a avaliação antes de distribuição.

## Identidade do jogo

Três classes com regras e identidade próprias:
- **Humanos:** armas, equipamentos e competências originais.
- **Vampiros:** capacidades sobrenaturais; V5 é baseline interna de pesquisa, com adaptação de ação em tempo real original.
- **Lobisomens:** poderes e transformação de um sistema original.

O mesmo personagem pode alternar entre:
- câmera isométrica/aérea ortográfica;
- câmera em primeira pessoa.

Classe e perspectiva são independentes. Alternar câmeras não cria ficha, inventário, posição ou progressão paralelos.

## Engine e projeto

- **Engine oficial:** Unreal Engine 5.9.
- **Projeto:** `Unreal/VampireDarkWorld.uproject`.
- **Runtime:** C++ para contratos e sistemas centrais; Blueprints para composição, visual e iteração de conteúdo.
- **Renderização desktop:** baseline Deferred com Lumen, Nanite e Virtual Shadow Maps quando o hardware permitir; criar perfis escaláveis e fallback.
- **Assets:** modelos, rigs, animações, materiais, ambientes e VFX originais ou licenciados, com registro de procedência.
- **Godot 4.8:** protótipo legado em `game/`, preservado temporariamente como referência de regras e comportamento. Não é mais o alvo de novas funcionalidades.

O projeto Unreal contém um bootstrap inicial do módulo C++, GameMode e Pawn de duas câmeras. **Ainda não é uma build jogável validada:** precisa ser aberto/compilado no Unreal Editor 5.9, receber mapa, assets, Blueprint de personagem e sistemas de gameplay portados. Consulte [Plano de migração](docs/production/UNREAL-MIGRATION-PLAN.md).

## Direção visual

A meta é um RPG gótico de alta qualidade, com ambientes modulares artísticos, materiais PBR, iluminação narrativa, neblina, interiores, personagens rigados, animações e VFX Niagara. Lumen/Nanite/PCG são ferramentas do pipeline; não substituem direção de arte nem assets finais.

## Desenvolvimento

Requisitos iniciais:
- Unreal Engine 5.9.
- Visual Studio/toolchain C++ suportado pela versão do Unreal ou Rider.
- Node.js 22+ para validação e testes do repositório.

Abrir o projeto pelo Unreal Editor: `Unreal/VampireDarkWorld.uproject`.

Validação documental e testes do repositório:
```bash
npm ci
npm run validate
npm run validate:unreal
npm test
```

A CI do GitHub valida metadados/contratos de fonte e mantém testes do protótipo Godot como regressão legada. Sem um runner com Unreal Engine 5.9 instalado e autorizado, a CI não declara compilação ou build Unreal aprovada.

## Diretrizes de engenharia

- uma entidade de personagem, uma ficha e duas câmeras;
- separação entre domínio, apresentação, UI e persistência;
- C++ para contratos de runtime e sistemas críticos; Blueprints para composição e conteúdo;
- Data Assets e Gameplay Tags para configuração de jogo;
- autoridade de servidor para dano, recursos, inventário, progressão e estado persistente quando multiplayer for iniciado;
- evidência antes de conclusão: especificado, implementado, compilado, testado e homologado são estados diferentes.

Consulte:
- `docs/decisions/ADR-0001-engine-selection.md`
- `docs/decisions/ADR-0002-narrative-baseline.md`
- `docs/architecture/system-overview.md`
- `docs/production/UNREAL-MIGRATION-PLAN.md`
- `docs/production/roadmap.md`
- `docs/visual/art-direction.md`
