# ADR-0001 — Seleção da engine 3D

- **Status:** Aceita — Unreal Engine 5.9 selecionada.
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

**Unreal Engine 5.9 é a engine oficial do VAMPIRE.**

A decisão considera o encaixe do conjunto de recursos com a direção visual e técnica definida: renderização 3D de alta fidelidade, câmera ortográfica para perspectiva isométrica, câmera em primeira pessoa, pipeline de personagem e animação, efeitos visuais e caminho para servidor dedicado. A versão 5.9 foi anunciada como disponível pela Epic em 10 de dezembro de 2026.

A seleção da engine está aprovada. Isso não significa que os sistemas do jogo, as duas câmeras, o criador de personagens ou o multiplayer já estejam implementados ou homologados. Essas capacidades ainda precisam ser comprovadas em protótipos e na fatia vertical.

### Fundamentação técnica

- A documentação oficial descreve a projeção ortográfica da Unreal como adequada a jogos isométricos e compatível com recursos de renderização da engine.
- A engine oferece um template oficial de primeira pessoa, que servirá como referência técnica para a perspectiva, não como definição do gênero ou do combate.
- O sistema de personagens modulares permite compor personagens a partir de componentes de malha esquelética. A estratégia concreta de roupas, corpo, morph targets, animação e custo em runtime será validada no protótipo.
- A Unreal oferece arquitetura de rede cliente-servidor e suporte a servidor dedicado. A arquitetura de autoridade, replicação e persistência do VAMPIRE será especificada e testada antes de produção multiplayer.
- A versão 5.9 amplia APIs Python do editor e recursos de integração com agentes. Unreal MCP e Unreal Canvas são identificados pela Epic como experimentais; não serão dependências obrigatórias de produção ou de CI.

## Arquitetura de implementação definida

1. **Estado único do personagem:** ficha, classe, atributos, habilidades, poderes, vida, recursos, inventário, progressão, posição e estado de combate pertencem à mesma entidade lógica.
2. **Duas rigs de câmera, não dois personagens:** o personagem controlado terá os modos isométrico/aéreo e primeira pessoa como componentes de apresentação e controle. A troca não cria Pawn paralelo nem duplica estado.
3. **Representação em primeira pessoa:** mãos/armas/itens podem usar malha de apresentação específica, desde que permaneçam vinculados ao mesmo personagem, animação, inventário, ação e autoridade de gameplay.
4. **Domínio desacoplado:** contratos de personagem, ficha, regras, recursos e catálogos devem permanecer independentes da Unreal sempre que viável. A integração com a engine será feita por adaptadores e componentes próprios.
5. **C++ e Blueprints:** C++ será a base para contratos/runtime, sistemas críticos de gameplay, validação e integração de rede. Blueprints serão usados para composição, configuração, apresentação, animação e iteração visual, evitando duplicar regras críticas em grafos.
6. **Conteúdo orientado a dados:** definições de classes, habilidades, poderes, itens, clãs e configurações serão mantidas em estruturas de dados versionáveis e validadas, separando catálogo de lógica de execução.
7. **Autoridade de rede:** a lógica que altera estado persistente ou competitivo deverá ser validada pela autoridade do servidor. A adoção de servidor dedicado será validada em uma etapa própria.
8. **Câmera sem vantagem mecânica:** projeção, HUD e apresentação podem variar, mas alcance, colisão, dano, custo, cooldown, hitboxes e resultados de regras vêm do mesmo sistema.

## Plano de validação na Unreal Engine 5.9

Os protótipos deixam de comparar engines e passam a comprovar a viabilidade da engine selecionada:

1. Criar um projeto de jogo Unreal versionado, com configuração reproduzível e pipeline de build.
2. Montar um ambiente urbano/noturno compacto com geometria, iluminação, obstáculos e navegação.
3. Implementar um personagem base com corpo inteiro, rig, animação e personalização em camadas.
4. Implementar câmera isométrica/aérea; testar projeção ortográfica e perspectiva, enquadramento, zoom, colisão e legibilidade.
5. Implementar câmera em primeira pessoa no mesmo personagem, incluindo mãos/itens e opções de conforto.
6. Alternar as câmeras sem duplicar personagem, resetar estado, alterar recursos ou criar vantagem mecânica.
7. Demonstrar um Humano com arma/equipamento, um Vampiro com poder sobrenatural e um Lobisomem com poder/transformação.
8. Validar animações, materiais, identidade visual de clãs e efeitos sobrenaturais em ambas as perspectivas.
9. Medir CPU, GPU, memória, carregamento, draw calls, animação e estabilidade nos dispositivos mínimos definidos para o projeto.
10. Fazer prova de conceito de replicação e servidor dedicado, sem antecipar detalhes ainda não aprovados da arquitetura multiplayer.
11. Integrar testes automatizados, validação de assets e build ao pipeline de CI.

## Licenciamento e custos

Na consulta de 2026-12-23, a página oficial da Epic informa que o uso para desenvolvimento de jogos é gratuito inicialmente e que a licença padrão de jogos aplica royalty de 5% sobre a receita bruta vitalícia acima de US$ 1 milhão diretamente atribuível ao produto. A página também informa tratamento sem royalties para receita gerada por vendas na Epic Games Store. Os termos completos, exceções, obrigações de notificação e condições vigentes deverão ser revalidados antes do lançamento comercial. Esta ADR não substitui análise jurídica da licença.

## Riscos e mitigação

- **Custo de hardware, compilação e builds:** definir hardware mínimo e orçamento de desempenho desde a primeira fatia vertical; automatizar builds incrementais.
- **Complexidade de C++ e da engine:** manter fronteiras de domínio claras, APIs pequenas, testes automatizados e usar Blueprints apenas onde agregarem produtividade.
- **Custo de personagem modular:** medir custo de componentes, animação, materiais e mesh merging; não adotar estratégia de otimização sem validar morph targets e requisitos de customização.
- **Dependência de recursos experimentais:** Unreal MCP, Unreal Canvas e demais recursos marcados como experimentais não podem ser requisitos para compilar, testar ou executar o jogo.
- **Escopo visual:** validar primeiro uma área compacta e um personagem representativo de cada classe antes de ampliar conteúdo.

## Consequências

- Unreal Engine 5.9 passa a ser a base oficial dos protótipos e da futura implementação do cliente.
- Unity e Godot deixam de ser candidatas ativas para este projeto; não serão criados protótipos equivalentes nelas.
- PRs de arquitetura e gameplay devem respeitar os contratos desacoplados e a arquitetura de estado único definidos aqui.
- PR 03 deverá estabelecer a estrutura do projeto Unreal, os limites entre domínio e engine, os contratos de personagem e a fundação do runtime.
- A seleção da engine não autoriza merge automático nem declara concluída a PR 02.

## Critérios de acompanhamento

- [x] Engine selecionada e aprovada pela direção.
- [x] Fontes oficiais da versão e dos principais recursos registradas.
- [x] Princípios arquiteturais de estado único e duas câmeras registrados.
- [ ] Projeto Unreal versionado e build reproduzível.
- [ ] Protótipo das duas câmeras no mesmo personagem.
- [ ] Teste de personagem modular, roupas, rig e animações.
- [ ] Demonstração das três classes e dos respectivos estilos de combate.
- [ ] Benchmark de cenário, câmera, locomoção, iluminação e desempenho.
- [ ] Teste inicial de replicação e servidor dedicado.
- [ ] Plataformas, hardware mínimo e orçamento de desempenho aprovados.
- [ ] CI, revisão e homologação do HEAD exato da PR 02 concluídas.

## Fontes oficiais consultadas

- Unreal Engine 5.9 disponível (10 dez. 2026): https://www.unrealengine.com/news/unreal-engine-5-9-is-now-available
- Câmera ortográfica: https://dev.epicgames.com/documentation/en-us/unreal-engine/orthographic-camera-in-unreal-engine
- Template First Person: https://dev.epicgames.com/documentation/en-us/unreal-engine/first-person-template-in-unreal-engine
- Personagens modulares: https://dev.epicgames.com/documentation/en-us/unreal-engine/working-with-modular-characters-in-unreal-engine
- Servidores dedicados: https://dev.epicgames.com/documentation/en-us/unreal-engine/setting-up-dedicated-servers-in-unreal-engine
- Licenciamento: https://www.unrealengine.com/license
- Alterações do EULA com a versão 5.9: https://www.unrealengine.com/news/whats-changing-in-the-unreal-engine-eula-with-5-9
