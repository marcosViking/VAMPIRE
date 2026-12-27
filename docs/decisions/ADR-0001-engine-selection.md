# ADR-0001 — Seleção da engine 3D

- **Status:** Aceita — Godot Engine 4.8 selecionada.
- **Data da decisão:** 2026-12-23
- **Responsáveis:** Direção do projeto VAMPIRE
- **PR de decisão:** PR 02 — Direção Visual, Câmeras e Engine.
- **Aprovação:** escolha explícita da direção do projeto.

## Contexto

VAMPIRE — DARK WORLD é um RPG de ação e horror sobrenatural 3D, com três classes (Humanos, Vampiros e Lobisomens) e duas perspectivas para o mesmo jogo:

1. Câmera isométrica/aérea, inspirada na perspectiva de Diablo II.
2. Câmera em primeira pessoa, inspirada somente no enquadramento de Counter-Strike.

A classe Humano utiliza armas e equipamentos. Vampiros e Lobisomens utilizam magia e poderes sobrenaturais. A perspectiva em primeira pessoa não transforma o produto em um shooter e não altera a identidade de combate.

A engine precisa suportar um personagem persistente apresentado nas duas câmeras, animação de corpo inteiro e recursos de primeira pessoa, personalização detalhada, identidade visual dos clãs, transformações, efeitos sobrenaturais, ambientes de horror, ferramentas de conteúdo e caminho técnico para multiplayer.

## Decisão

**Godot Engine 4.8 é a engine oficial do VAMPIRE.**

A direção do projeto escolheu Godot 4.8 para priorizar uma base de desenvolvimento e distribuição mais enxuta, open source, sem royalties de engine e com suporte a diferentes perfis de hardware. Godot 4.8 foi publicada como versão estável em 10 de dezembro de 2026.

A seleção está aprovada. Isso não significa que os sistemas do jogo, as duas câmeras, o criador de personagens ou o multiplayer já estejam implementados ou homologados. O consumo real do VAMPIRE depende de conteúdo, renderer, resolução, efeitos, quantidade de personagens e orçamento de desempenho; deverá ser medido na fatia vertical, não presumido a partir dos requisitos mínimos da engine.

### Fundamentação técnica

- O editor Godot 4.8 lista requisitos mínimos de 4 GB de RAM para trabalhar em projetos simples 2D/3D. A documentação lista 2 GB de RAM como mínimo para um projeto exportado simples. Esses números são referências mínimas da engine, não estimativas para VAMPIRE.
- Godot oferece três renderizadores: Forward+, Mobile e Compatibility. Mobile é a configuração inicial do protótipo por equilibrar recursos 3D com foco em cenas simples e performance; Compatibility será avaliado para hardware antigo/mais amplo. Forward+ ficará disponível se os requisitos visuais justificarem o custo.
- Camera3D oferece projeção ortogonal e em perspectiva, atendendo diretamente aos dois modos de câmera pretendidos.
- Skeleton3D fornece hierarquia de ossos e suporte à animação esquelética. A estratégia concreta de roupas, meshes modulares, morphs, rigs e transformações será validada no protótipo.
- A API multiplayer do Godot abstrai peers e inclui implementações ENet, WebRTC e WebSocket. O servidor dedicado pode ser exportado e executado em modo headless, sem renderer gráfico.
- Godot é distribuído sob licença MIT. Ao redistribuir o engine junto do jogo, o aviso de copyright e o texto/licença correspondentes precisam ser incluídos na documentação ou créditos.

## Arquitetura de implementação definida

1. **Estado único do personagem:** ficha, classe, atributos, habilidades, poderes, vida, recursos, inventário, progressão, posição e estado de combate pertencem à mesma entidade lógica.
2. **Personagem único e duas câmeras:** um único CharacterBody3D/entidade controlável conterá os componentes de apresentação e controle dos modos isométrico/aéreo e primeira pessoa. A troca não cria outro personagem nem duplica estado.
3. **Câmera isométrica:** Camera3D com projeção ortogonal como ponto de partida, com zoom e limites de enquadramento ajustáveis.
4. **Câmera em primeira pessoa:** Camera3D com projeção em perspectiva vinculada ao mesmo personagem. Mãos/armas/itens podem usar meshes de apresentação próprios, mas permanecem ligados à mesma ficha, animação, inventário, ações e autoridade de gameplay.
5. **Domínio orientado a dados:** Resources tipados e dados versionáveis para definições de classes, habilidades, poderes, itens, clãs e configurações; lógica de domínio separada da apresentação e das cenas.
6. **Linguagem principal:** GDScript tipado será a escolha padrão para gameplay, ferramentas internas e integração com cenas. C# não será dependência inicial. GDExtension/C++ só será introduzido para gargalos comprovados por profiling ou integração que realmente exija código nativo.
7. **Composição modular:** cenas e nós reutilizáveis para personagem, câmera, animação, HUD, interação, combate e efeitos. Evitar singletons globais para estado mutável de gameplay; Autoloads devem ficar restritos a serviços de aplicação bem delimitados.
8. **Autoridade de rede:** clientes enviam intenções/inputs; servidor valida ações e alterações de estado persistente. RPCs não substituem validação de regras, autorização, limites e proteção contra manipulação.
9. **Servidor dedicado:** manter preset específico de exportação headless, removendo recursos visuais não necessários no servidor. Cliente e servidor compartilham contratos de domínio, não a apresentação.
10. **Câmera sem vantagem mecânica:** projeção, HUD e apresentação podem variar, mas alcance, colisão, dano, custo, cooldown, hitboxes e resultados das regras vêm do mesmo sistema.

## Estratégia inicial de renderização

- **Protótipo inicial:** renderer Mobile.
- **Compatibilidade:** executar benchmark com renderer Compatibility em hardware de entrada e GPUs sem suporte Vulkan.
- **Qualidade superior:** considerar Forward+ apenas se a direção visual exigir recursos que não sejam viáveis nos outros renderizadores e se o hardware-alvo permitir.
- **Decisão final por plataforma:** será definida com benchmark real, usando a mesma cena, resolução, efeitos, número de entidades e perfil de câmera.
- **Não assumir que um renderer é automaticamente mais rápido em todos os dispositivos:** a documentação oficial ressalta que a escolha depende do hardware, plataformas e recursos gráficos necessários.

## Protótipo técnico inicial incluído na PR 02

O diretório `game/` contém agora um projeto Godot 4.8 executável para validar a primeira parte da arquitetura de câmeras:

- Uma única entidade física `CharacterBody3D` mantém movimento e colisão.
- A câmera isométrica usa projeção ortogonal; a câmera em primeira pessoa usa perspectiva.
- A troca ativa uma câmera por vez e altera somente a apresentação; não instancia outro personagem.
- O teste headless verifica projeções, alternância, visibilidade do corpo e deslocamento do mesmo personagem.
- Um segundo smoke test inicia servidor ENet e cliente em processos Godot separados; o cliente transmite intenção, o servidor rejeita entrada inválida, calcula a posição e replica o resultado a partir da autoridade.
- A CI instala Godot 4.8.0 e executa importação, teste técnico, boot da cena e round-trip multiplayer.

**Limites:** as silhuetas de classe são primitivas placeholder, sem rig esquelético, animações ou assets finais. Também não há poderes, combate, benchmark Mobile/Compatibility, export de servidor dedicado ou multiplayer de produção. O smoke test de rede valida somente um fluxo local ENet entre dois processos; não prova escalabilidade, segurança de sessão, persistência, matchmaking ou operação pública.

## Plano de validação na Godot 4.8

1. Criar projeto Godot 4.8 versionado, com versão pinada, estrutura de pastas, configurações e pipeline de importação/exportação reproduzíveis.
2. Configurar renderer Mobile no protótipo e criar benchmark comparativo com Compatibility; avaliar Forward+ somente se houver requisito não atendido.
3. Montar ambiente urbano/noturno compacto com geometria, iluminação, obstáculos e navegação.
4. Implementar personagem base com corpo inteiro, Skeleton3D, AnimationPlayer/AnimationTree e personalização em camadas.
5. Implementar câmera isométrica ortogonal com movimento, enquadramento, zoom, colisão e legibilidade.
6. Implementar câmera em primeira pessoa no mesmo personagem, incluindo mãos/itens e opções de conforto.
7. Alternar câmeras sem duplicar personagem, resetar estado, alterar recursos ou criar vantagem mecânica.
8. Demonstrar um Humano com arma/equipamento, um Vampiro com poder sobrenatural e um Lobisomem com poder/transformação.
9. Validar roupas, meshes modulares, animações, transformações e efeitos sobrenaturais nas duas perspectivas.
10. Medir CPU, GPU, RAM, VRAM, carregamento, tamanho de build, draw calls, animação e estabilidade no hardware mínimo definido.
11. Criar prova de conceito de MultiplayerAPI/ENet com autoridade no servidor, export headless e testes de clientes simultâneos.
12. Integrar validação de projeto, testes automatizados e exportação headless ao pipeline de CI.

## Licenciamento e custos

Godot Engine é software livre e open source sob licença MIT, permitindo uso comercial e redistribuição. Ao redistribuir o engine, deve-se incluir o aviso de copyright e a licença em documentação ou créditos. A licença da engine não substitui a verificação de licenças de assets, plugins, fontes, bibliotecas e conteúdos de terceiros incorporados ao jogo.

## Riscos e mitigação

- **Orçamento visual 3D:** evitar assumir que o menor requisito básico da engine garante o visual pretendido. Definir orçamento de CPU/GPU/RAM/VRAM e fazer benchmark no cenário real.
- **Ferramentas e fluxo de assets:** a equipe deverá validar importação, rigging, retarget, criação de roupa, shaders, VFX e versionamento. Criar ferramentas específicas somente onde a necessidade for demonstrada.
- **Personalização modular:** testar composição de meshes, Skeleton3D, materiais e morph targets em uma personagem com muitas peças antes de expandir o criador.
- **Renderers diferentes:** testar materiais, iluminação e efeitos no Mobile e Compatibility; não assumir paridade visual completa entre renderizadores.
- **Multiplayer:** a API de rede oferece transporte e RPCs, mas não entrega automaticamente backend de contas, matchmaking, persistência, segurança ou escalabilidade de MMO. Essas partes exigem arquitetura e testes próprios.
- **Performance:** introduzir GDExtension/C++ só após profiling apontar gargalo; evitar otimização especulativa e fork da engine.
- **Atualizações da engine:** fixar a versão 4.8 no projeto e avaliar patches 4.8.x por CI antes de atualizar o ambiente de produção.

## Consequências

- Godot Engine 4.8 passa a ser a base oficial dos protótipos e da implementação do cliente.
- Unreal Engine e Unity deixam de ser candidatas ativas; não serão criados protótipos equivalentes nelas.
- PRs de arquitetura e gameplay devem respeitar os contratos de domínio e a arquitetura de estado único definidos aqui.
- PR 03 deverá estabelecer a estrutura do projeto Godot, organização de cenas e Resources, limites entre domínio e engine, contratos de personagem e fundação do runtime.
- A seleção da engine não autoriza merge automático nem declara concluída a PR 02.

## Critérios de acompanhamento

- [x] Engine selecionada e aprovada pela direção.
- [x] Versão 4.8 confirmada como estável em fonte oficial.
- [x] Licença MIT e requisitos gerais documentados.
- [x] Princípios arquiteturais de estado único e duas câmeras registrados.
- [x] Projeto Godot 4.8 versionado e importação headless integrada e aprovada na CI do HEAD atual.
- [ ] Benchmark Mobile versus Compatibility no mesmo cenário.
- [x] Protótipo inicial das duas câmeras no mesmo CharacterBody3D, com smoke test headless.
- [ ] Teste de personagem modular, roupas, rig e animações.
- [ ] Demonstração das três classes e respectivos estilos de combate.
- [ ] Benchmark de cenário, câmera, locomoção, iluminação e desempenho.
- [x] Smoke test inicial ENet entre processos Godot headless, com validação de entrada e replicação autoritativa.
- [ ] Exportação e teste de servidor dedicado headless com múltiplos clientes.
- [ ] Plataformas, hardware mínimo e orçamento de desempenho aprovados.
- [x] Workflow de validação Node.js/Godot definido para cada atualização da PR; a aprovação corrente deve ser conferida nos checks vinculados ao HEAD atual, sem reutilizar evidência histórica.
- [ ] Revisão independente e homologação do HEAD exato da PR 02.

## Fontes oficiais consultadas

- Godot 4.8 estável (10 dez. 2026): https://godotengine.org/download/archive/4.8-stable/
- Requisitos do sistema Godot 4.8: https://docs.godotengine.org/en/4.8/about/system_requirements.html
- Visão geral dos renderizadores: https://docs.godotengine.org/en/4.8/tutorials/rendering/renderers.html
- Camera3D e projeção ortogonal: https://docs.godotengine.org/en/4.8/classes/class_camera3d.html
- Skeleton3D: https://docs.godotengine.org/en/4.8/classes/class_skeleton3d.html
- Multiplayer de alto nível: https://docs.godotengine.org/en/4.8/tutorials/networking/high_level_multiplayer.html
- Exportação de servidores dedicados: https://docs.godotengine.org/en/4.8/tutorials/export/exporting_for_dedicated_servers.html
- Licença MIT: https://godotengine.org/license
