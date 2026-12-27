# VAMPIRE — DARK WORLD | Unreal Engine 5.9

Este é o projeto oficial do cliente 3D. Abra `VampireDarkWorld.uproject` pelo Epic Games Launcher/Unreal Editor 5.9.

## Estado do código

O bootstrap e a primeira passagem C++ incluem:
- módulo `VampireDarkWorld`, Game/Editor targets e `AVDWGameMode`;
- `AVDWCharacter`, um único Pawn com câmera isométrica ortográfica e primeira pessoa;
- céu HDR dinâmico inicial com Sky Atmosphere, sol direcional físico e Sky Light com captura em tempo real;
- perfis das três classes, atributos, saúde, recursos, regeneração e identidade de habilidade;
- ataque básico e habilidades iniciais por classe: Disparo Tático, Toque Predatório e Ruptura Feral;
- cooldowns, custos, cura vampírica, estado feral e multiplicador de dano;
- inimigo com perseguição direta simples, ataque, vida, morte e recompensa de XP;
- progressão de nível e save/load local com schema versionado.

**Ainda não é uma build jogável validada.** O código-fonte ainda precisa ser compilado no Unreal Engine 5.9. Não há mapa de produção, Blueprint final, meshes esqueléticas, rigs/animações, HUD/UMG, campanha portável nem arte final. O inimigo atual não usa NavMesh; sua perseguição direta é um protótipo para uma arena aberta.

## Céu e iluminação HDR

O `AVDWGameMode` cria um ambiente atmosférico quando o mapa ainda não contém atores de céu/iluminação:
- `SkyAtmosphere` para dispersão atmosférica e gradiente do céu;
- `DirectionalLight` configurada como sol atmosférico, com intensidade física e temperatura de cor;
- `SkyLight` móvel com captura em tempo real para iluminação indireta do ambiente.

Cada tipo de ator é verificado separadamente: o bootstrap preserva os que já existem no mapa e cria somente os que faltam. O renderer habilita Sky Atmosphere e o caminho de Volumetric Clouds, mas nuvens visíveis ainda exigem um ator `VolumetricCloud` com material volumétrico configurado no Editor. A lua, o céu dramático avermelhado, a névoa e a exposição artística também dependem da composição e dos assets do mapa. Esta implementação é um céu atmosférico HDR dinâmico, não uma panorâmica HDRI importada; ainda precisa de compilação C++ e validação visual no Unreal Editor 5.9.

## Ambiente de desenvolvimento

- Unreal Engine 5.9 instalado pelo Epic Games Launcher ou distribuição autorizada.
- Windows 10 22H2 ou Windows 11, conforme a matriz de suporte da versão.
- Visual Studio 2022 17.14+ ou Visual Studio 2026 18.0+, com MSVC e Windows SDK compatíveis; Rider também é suportado.
- Recomendação do fabricante: 32 GB RAM e GPU DirectX 12 com 8 GB ou mais de VRAM. O orçamento mínimo do jogo ainda depende de benchmark.

## Compilação

1. Instale Unreal Engine 5.9 e o toolchain C++ correspondente.
2. Abra `VampireDarkWorld.uproject`.
3. Gere os arquivos de projeto C++ quando solicitado.
4. Compile `VampireDarkWorldEditor` em Win64/Development.
5. Compile `VampireDarkWorld` em Win64/Development.
6. Crie um mapa de teste e defina `AVDWGameMode`.
7. Crie um Blueprint derivado de `AVDWCharacter` e outro de `AVDWEnemyCharacter`; atribua meshes e materiais licenciados/originais.
8. Registre logs, versão completa da engine e commit.

A workflow `.github/workflows/unreal-build.yml` executa essa compilação quando existir runner self-hosted com label `unreal-5.9` e a variável `VAMPIRE_UNREAL_RUNNER_ENABLED=true`.

## Controles iniciais

| Ação | Tecla |
|---|---|
| Mover | WASD |
| Olhar na primeira pessoa | Mouse |
| Pular | Espaço |
| Alternar câmera | V |
| Selecionar classe para teste | 1 / 2 / 3 |
| Ataque básico | F |
| Habilidade da classe | Q |

Os atalhos 1/2/3 são ferramentas de teste, não a mecânica final de seleção de personagem. A configuração inicial usa Axis/Action Mappings do projeto; a migração completa para Enhanced Input é tarefa técnica posterior.

## Renderização

O preset inicial usa Deferred, Lumen, Nanite e Virtual Shadow Maps para avaliação desktop. Criar perfis escaláveis/fallback e executar benchmarks na cena real. Não tratar as configurações atuais como benchmark ou requisito final de hardware.
