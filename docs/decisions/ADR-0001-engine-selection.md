# ADR-0001 — Engine oficial: Unreal Engine 5.9

- **Status:** Aceita — decisão atual da direção do projeto.
- **Data:** 2026-12-27
- **Substitui:** decisão Godot Engine 4.8 registrada em 2026-12-23.
- **Escopo:** cliente 3D de VAMPIRE — DARK WORLD.
- **Versão de referência:** Unreal Engine 5.9 (release público de 2026-12-10).

## Contexto e motivação

VAMPIRE — DARK WORLD é um RPG de ação e horror sobrenatural 3D, com três classes (Humanos, Vampiros e Lobisomens), combate em tempo real, campanha urbana e duas perspectivas no mesmo personagem:

1. câmera isométrica/aérea, ortográfica;
2. câmera em primeira pessoa, em perspectiva.

A branch experimental da PR #8 tentou uma primeira passagem visual na Godot 4.8 usando geometria e materiais procedurais em runtime. A captura de dezembro de 2026 comprovou renderização, mas a direção visual não atingiu o padrão de qualidade desejado; essa proposta não foi integrada à linha principal. A decisão de mudar de engine foi explícita da direção do projeto.

A mudança não parte da premissa de que uma engine, sozinha, cria arte bonita. O objetivo é adotar um fluxo de produção com ferramentas de ambiente, iluminação, materiais, geometria, animação, rigging e composição visual mais adequadas à meta de fidelidade. A qualidade continuará dependendo de direção de arte, assets, iluminação, composição, animação e revisão humana.

## Decisão

**Unreal Engine 5.9 passa a ser a engine oficial do VAMPIRE — DARK WORLD.**

A Godot 4.8 deixa de ser alvo de novas funcionalidades e permanece temporariamente como protótipo legado de referência. Sua remoção só ocorrerá depois que a fatia vertical Unreal reproduzir e passar pelos critérios de paridade definidos no plano de migração.

A versão 5.9 foi anunciada como disponível em 10 de dezembro de 2026. A Epic destaca melhorias de mundo, animação, renderização e integração de ferramentas de IA/Python. Recursos experimentais ou beta não entram no caminho crítico sem avaliação técnica. Fonte oficial: https://www.unrealengine.com/news/unreal-engine-5-9-is-now-available

## Motivos da escolha

- **Fidelidade visual:** pipeline de renderização desktop com Lumen para iluminação global/reflexos dinâmicos, Nanite para geometria virtualizada e Virtual Shadow Maps, quando suportados pelo hardware-alvo.
- **Produção de ambientes:** PCG para auxiliar distribuição e variação de elementos; kits modulares, materiais PBR, decals, foliage e composição manual continuarão sendo responsabilidade da equipe de arte.
- **Personagens:** pipeline de Skeletal Mesh, Skeleton, Animation Blueprint, IK Rig/Retargeter, Control Rig e meshes modulares para roupas/equipamentos e transformações.
- **Gameplay:** C++ para sistemas de domínio, estado e componentes críticos; Blueprints para composição de atores, apresentação, efeitos e iteração de conteúdo.
- **Evolução de poderes:** avaliar Gameplay Ability System (GAS) para habilidades, custos, cooldowns, efeitos, tags e futura replicação, sem introduzir o plugin antes do primeiro protótipo de habilidade validar a arquitetura.
- **Câmeras:** duas câmeras no mesmo Character/Pawn, com alternância de apresentação e controle sem duplicar ficha, inventário, posição, vida ou progressão.
- **Ferramentas:** editor integrado e fluxo de importação/produção mais adequado a um projeto com foco alto em ambientes, personagens, animações e VFX.

## Arquitetura aprovada

1. **Runtime oficial:** diretório `Unreal/`, projeto `VampireDarkWorld.uproject`, engine associada a 5.9.
2. **Linguagens:** C++ para contratos e lógica central; Blueprints para composição visual e iteração. Python será usado em ferramentas de editor/pipeline, nunca como substituto da lógica autoritativa do runtime.
3. **Personagem único:** uma classe derivada de `ACharacter` mantém estado lógico; câmera ortográfica isométrica e câmera em perspectiva de primeira pessoa são componentes do mesmo Pawn.
4. **Dados:** Data Assets tipados para classes, atributos, habilidades, clãs/facções, itens e missões; Gameplay Tags para estados e classificação; migrações de save com versão explícita.
5. **Combate:** domínio separado da apresentação. Animação, VFX e câmera não decidem dano, custos, cooldowns ou resultados.
6. **UI:** UMG para HUD e ficha; navegação, acessibilidade e resolução precisam ser testadas em ambas as perspectivas.
7. **Mundo:** começar com um mapa vertical compacto de Santa Bruma. World Partition só será adotado quando a escala e o streaming exigirem. PCG será auxiliar, não substituto da composição artística.
8. **Multiplayer futuro:** comandos/intenção do cliente, autoridade do servidor, validação transacional e replicação explícita. O protótipo atual continua single-player.
9. **Backend:** identidade, contas, sessões e persistência online continuam desacoplados do cliente e serão implementados depois da fatia vertical.
10. **Assets:** somente assets originais ou com origem/licença verificada; cada asset importado deve constar no registro de ativos.

## Direção visual e renderização

- **Plataforma inicial:** Windows x86_64, desktop, DirectX 12.
- **Baseline de qualidade:** Desktop Deferred com Lumen, Nanite e Virtual Shadow Maps habilitados onde suportados.
- **Escalabilidade:** criar perfis Low/Medium/High/Epic e fallback gráfico; não presumir que o hardware de entrada suporta o baseline máximo.
- **Lumen:** usar iluminação global e reflexos dinâmicos em mapas e interiores onde a GPU permitir; avaliar fallback sem Lumen para hardware legado.
- **Nanite:** usar em meshes compatíveis; personagens esqueléticos, materiais especiais e assets que não atendam às restrições terão pipeline convencional/LOD.
- **PCG:** ferramentas para variação de ruínas, vegetação, detritos e props; pontos focais e narrativa ambiental serão compostos manualmente.
- **Arte:** substituir geometrias de debug por modelos autorais, kits modulares, texturas PBR, decals, rigs, animações e Niagara VFX. Primitivas ficam restritas a blockout e testes.
- **Meta de performance:** definida por benchmark da cena real; orçamento de FPS, CPU, GPU, RAM e VRAM ainda precisa de aprovação.

A documentação da Epic para a versão 5.9 recomenda Windows 11, Visual Studio 2022 17.14+ ou Visual Studio 2026 18.0+ com MSVC/Windows SDK compatíveis, 32 GB de RAM e GPU DirectX 12 com 8 GB ou mais de VRAM para desenvolvimento. Windows 10 22H2 também aparece na matriz de suporte do Editor; confirmar a combinação exata de OS/toolchain no ambiente alvo. Lumen e Nanite possuem requisitos adicionais de GPU/DirectX 12/Shader Model 6. Isso é uma referência do fabricante, não a especificação final do jogo. Fontes:
- https://dev.epicgames.com/documentation/en-us/unreal-engine/hardware-and-software-specifications-for-unreal-engine?application_version=5.9
- https://dev.epicgames.com/documentation/en-us/unreal-engine/lumen-technical-details-in-unreal-engine?application_version=5.9

## Migração da Godot

- Congelar novas funcionalidades no cliente Godot.
- Preservar a implementação atual em `game/` como referência temporária de regras, fluxos e validações.
- Portar contratos e comportamento, não copiar a arquitetura de Nodes/GDScript literalmente.
- Reimplementar e testar, nesta ordem: pawn/câmeras/movimento; dados de personagem e classes; combate/habilidades; IA inimiga; missão/campanha; save/load; HUD/ficha; mapas; base de rede.
- Só retirar o projeto Godot quando a versão Unreal passar os gates de paridade, build, execução e revisão visual.

## Licenciamento

Unreal Engine não é licenciada sob MIT. Aplicam-se o EULA da Epic e as condições de uso da versão adotada. Para jogos distribuídos a terceiros que usem o runtime da engine, o licenciamento padrão é baseado em royalties: 5% da receita bruta vitalícia diretamente atribuível ao produto após o primeiro US$ 1 milhão; vendas na Epic Games Store são isentas conforme a página de licenciamento. A Epic anunciou alterações no EULA com a 5.9, em vigor desde 10 de dezembro de 2026. O limite de receita bruta para a categoria de licença por assento foi elevado para US$ 10 milhões em condições descritas pela Epic; as condições de royalties, isenções e categorias de uso variam. Confirmar o EULA e a opção de licença aplicável ao projeto com a Epic antes da distribuição. Revisar o EULA oficial antes de qualquer distribuição comercial.

Fontes oficiais:
- https://www.unrealengine.com/license
- https://www.unrealengine.com/news/whats-changing-in-the-unreal-engine-eula-with-5-9

O código do jogo desenvolvido pela equipe continua sendo propriedade do projeto conforme seus termos próprios; código-fonte da engine não deve ser republicado sob MIT/GPL nem confundido com o código do jogo.

## Toolchain e hardware de referência\n\n- Windows 10 22H2 ou Windows 11, de acordo com a matriz oficial da versão 5.9.\n- Visual Studio 2022 17.14+ ou Visual Studio 2026 18.0+, com MSVC e Windows SDK dentro das versões suportadas.\n- 32 GB RAM e GPU DirectX 12 com 8 GB+ VRAM como recomendação de workstation do fabricante; não representa o requisito mínimo do jogo.\n- A build automatizada depende de runner Windows self-hosted que possua Unreal Engine 5.9 instalado/licenciado e toolchain correspondente.\n\nFontes oficiais: https://dev.epicgames.com/documentation/en-us/unreal-engine/hardware-and-software-specifications-for-unreal-engine?application_version=5.9 e https://dev.epicgames.com/documentation/en-us/unreal-engine/setting-up-visual-studio-for-unreal-engine?application_version=5.9.\n\n## Limites de homologação\n\nA aprovação da arquitetura e dos testes estáticos não é homologação visual. A revisão visual manual, benchmark em hardware-alvo e validação de multiplayer permanecem gates separados; nenhum teste documental substitui a execução do runtime Unreal.\n\n## Critérios de aprovação da migração

- [ ] Projeto abre no Unreal Engine 5.9 sem erro de carregamento.
- [ ] Build C++ de Editor e Game concluída com toolchain suportada.
- [ ] Um único personagem alterna entre câmera isométrica ortográfica e primeira pessoa.
- [ ] Movimento, colisão e orientação são coerentes nos dois modos.
- [ ] Três classes possuem identidade visual artística e dados separados.
- [ ] Um loop mínimo de combate com inimigo, dano, habilidade e feedback visual funciona.
- [ ] Santa Bruma tem blockout navegável e uma primeira composição artística aprovada.
- [ ] Lumen/Nanite/PCG foram avaliados na cena real com fallback de escalabilidade.
- [ ] Save/load versionado mantém classe, atributos, recursos e progresso.
- [ ] HUD e ficha funcionam nas duas perspectivas.
- [ ] Testes e build reprodutível no ambiente-alvo.
- [ ] Revisão visual manual em hardware definido.

## Consequências e riscos

- O tamanho do projeto, a memória usada pelo editor, o tempo de compilação e a complexidade de produção de assets aumentam em relação ao protótipo Godot.
- O ganho de fidelidade depende de modelos, materiais, iluminação, animação e composição reais; não é resultado automático de habilitar Lumen/Nanite.
- A equipe precisa manter um perfil gráfico escalável e validar o hardware mínimo.
- A migração exige reimplementar sistemas e cenas; scripts GDScript não são convertidos automaticamente em C++/Blueprints.
- O projeto não será marcado como migrado enquanto a build Unreal e a paridade mínima não forem comprovadas.
