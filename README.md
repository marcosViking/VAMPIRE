# VAMPIRE — DARK WORLD

Repositório de produção do **VAMPIRE — DARK WORLD**, um RPG de ação e horror sobrenatural 3D. **Unreal Engine 5.9 é a engine oficial**, conforme ADR-0001. V5 é a referência canônica interna somente para o domínio Vampiro; narrativa, regras em tempo real, interface e assets desenvolvidos para o jogo são originais.

> A decisão editorial está registrada na ADR-0002. Ela não declara licença, parceria ou afiliação oficial. Direitos de marcas, cenário e elementos de terceiros continuam sujeitos a avaliação antes de distribuição.

## Identidade do jogo

Três classes com regras e identidade próprias:
- **Humanos:** armas, equipamentos e competências originais.
- **Vampiros:** capacidades sobrenaturais; V5 é baseline interna de pesquisa, com adaptação de ação em tempo real original.
- **Lobisomens:** poderes e transformação de um sistema original.

O mesmo personagem alterna entre câmera isométrica/aérea ortográfica e câmera em primeira pessoa. Classe e perspectiva são independentes: a troca de câmera não cria ficha, inventário, posição ou progressão paralelos.

## Engine e projeto

- **Engine oficial:** Unreal Engine 5.9.
- **Projeto:** `Unreal/VampireDarkWorld.uproject`.
- **Runtime:** C++ para domínio, estado e sistemas de gameplay; Blueprints para composição, apresentação, UI e conteúdo.
- **Renderização desktop:** Deferred com Lumen, Nanite e Virtual Shadow Maps quando o hardware permitir; criar perfis escaláveis e fallback.
- **Assets:** modelos, rigs, animações, materiais, ambientes e VFX originais ou licenciados, com procedência registrada.
- **Godot 4.8:** protótipo legado em `game/`, congelado como fonte temporária de comportamento/testes. Não recebe novas funcionalidades e não é o runtime oficial.

## Estado técnico da migração

O projeto Unreal já contém:
- módulo C++ e targets Game/Editor;
- `AVDWGameMode` e `AVDWCharacter` com as duas câmeras no mesmo Pawn;
- perfis de Humano, Vampiro e Lobisomem, atributos, saúde, recursos e regeneração;
- ataque básico, habilidades iniciais por classe, custos, cooldowns e forma feral;
- inimigo com perseguição simples, ataque, dano, morte e XP;
- progressão de nível e save/load local versionado.

**Limite importante:** esses sistemas foram portados em código-fonte, mas ainda não foram compilados no UnrealBuildTool nem homologados em runtime Unreal. Ainda faltam mapa Unreal, Blueprint de apresentação, meshes esqueléticas, rigs/animações, UMG, VFX finais, campanha portável e captura gráfica do runtime. Consulte [Plano de migração](docs/production/UNREAL-MIGRATION-PLAN.md).

## Direção visual

A meta é um RPG gótico de alta qualidade: kits arquitetônicos modulares, materiais PBR, iluminação narrativa, névoa, interiores, personagens rigados, animações e Niagara. Lumen/Nanite/PCG são ferramentas, não substitutos de direção de arte nem de assets finais. A proposta visual procedural Godot da PR #8 não integra esta migração: ela não foi aprovada como direção visual final e permanece fora da branch limpa Unreal.

## Desenvolvimento

Requisitos de referência:
- Unreal Engine 5.9;
- Windows compatível com UE 5.9;
- Visual Studio 2022 17.14+ ou Visual Studio 2026 18.0+, com toolchain MSVC/Windows SDK compatível, ou Rider;
- Node.js 22+ para validação e testes do repositório.

Abrir `Unreal/VampireDarkWorld.uproject` pelo Unreal Editor 5.9. Para compilar manualmente, use os targets `VampireDarkWorldEditor` e `VampireDarkWorld` em Win64/Development.

Validação local:
```bash
npm ci
npm run validate
npm run validate:unreal
npm test
```

A CI comum valida metadados/contratos de fonte e regressões do protótipo Godot. A compilação nativa Unreal é um job separado que exige runner Windows self-hosted com Unreal 5.9 instalado/licenciado. Sem essa máquina, não declarar build Unreal aprovada.

## Diretrizes de engenharia

- uma entidade de personagem, uma ficha e duas câmeras;
- separação entre domínio, apresentação, UI e persistência;
- dano, custo, cooldown, progressão e estado não dependem de animação/VFX;
- C++ para sistemas centrais; Blueprints para composição e conteúdo;
- autoridade de servidor para dano, recursos, inventário, progressão e estado persistente quando multiplayer for iniciado;
- evidência antes de conclusão: especificado, implementado, compilado, testado e homologado são estados diferentes.

Consulte:
- `docs/decisions/ADR-0001-engine-selection.md`
- `docs/decisions/ADR-0002-narrative-baseline.md`
- `docs/architecture/system-overview.md`
- `docs/production/UNREAL-MIGRATION-PLAN.md`
- `docs/production/roadmap.md`
- `docs/visual/art-direction.md`
- `docs/assets/ASSET-REGISTER.md`
