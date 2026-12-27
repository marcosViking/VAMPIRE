# Unreal prototype — primeira fatia jogável

## Objetivo

Esta entrega adiciona uma arena de combate original inspirada no fluxo de ação isométrico de ARPGs clássicos: clicar para deslocar/selecionar um inimigo, aproximar-se, atacar, usar habilidades, recolher poções e ganhar experiência. Não reproduz mapas, personagens, arte, áudio ou textos de Diablo II.

## Direção visual oficial e HUD

A identidade visual de jogo passa a ter duas perspectivas sobre o mesmo personagem e a mesma sessão:

- **Primeira pessoa (FPS):** enquadramento de combate na altura dos olhos, inspirado na leitura de um FPS tático: mãos e equipamento no primeiro plano, mira central, mouse para olhar e combate direcionado pelo centro da câmera.
- **Terceira pessoa isométrica (ARPG):** câmera elevada/ortográfica, personagem inteiro legível, movimentação por clique e combate com leitura de arena inspirada em ARPGs clássicos.
- **HUD inferior persistente:** dock gótico na borda inferior nas duas câmeras, com vida à esquerda, habilidades no centro, recurso à direita e XP na base. Poções ficam identificadas nos atalhos 4 e 5. Radar, objetivo e alvo permanecem em áreas superiores para não competir com a barra de ação.
- **Unidade de jogo:** alternar com V muda apenas a câmera e a apresentação; personagem, posição, atributos, inimigos, recursos, cooldowns e progresso permanecem compartilhados.

A referência é uma direção de arte original de fantasia gótica. Não copiar interface, ícones, mapas, personagens, modelos, animações ou outros assets protegidos de jogos existentes. O HUD atual é um layout funcional em Canvas C++; slots e visuais ainda precisam de arte final e migração para UMG.

## Como executar no Unreal Engine 5.9

1. Abra o projeto `Unreal/VampireDarkWorld.uproject`.
2. Gere os arquivos de projeto C++ se o Unreal solicitar.
3. Compile `VampireDarkWorldEditor` em Win64 / Development.
4. Abra um nível vazio ou um nível de teste sem `PlayerStart` e pressione Play.
5. O GameMode gera automaticamente o blockout de Santa Bruma, o ponto de início, cinco inimigos, tochas e poções. Se o nível já tiver um `PlayerStart`, ele é tratado como um nível autoral e o blockout automático não será criado.
6. Compile também o target Game antes de empacotar.

## Controles

| Entrada | Ação |
|---|---|
| Clique esquerdo no chão | Caminhar até o ponto |
| Clique esquerdo no inimigo | Selecionar e perseguir; atacar automaticamente ao entrar no alcance |
| Clique direito | Habilidade da classe |
| F | Ataque corpo a corpo |
| Q | Habilidade da classe |
| 1 / 2 / 3 | Humano / Vampiro / Lobisomem |
| 4 / 5 | Poção de vida / poção de recurso |
| Mouse wheel | Zoom isométrico |
| WASD | Movimento direto |
| Mouse (1ª pessoa) | Olhar e mirar |
| Clique esquerdo (1ª pessoa) | Golpe mirando pelo centro da tela |
| Clique direito / Q | Habilidade da classe mirando pela câmera |
| V | Alternar câmera isométrica / primeira pessoa |
| F5 / F9 | Salvar / carregar personagem |

## Loop de jogo implementado

- Arena de blockout com piso, perímetro, colunas, fog e iluminação atmosférica.
- Personagem visível por meshes básicos do próprio Unreal; silhuetas provisórias, sem rig ou animação final.
- Modo de primeira pessoa com antebraços/mãos, espada, foco de magia na mão esquerda, luz local vermelha/azul/âmbar por classe e sway simples procedural; estes são proxies geométricos, não mãos/armas finais esqueléticas.
- Cinco inimigos com perseguição direta, ataques, vida, morte e recompensa de XP.
- Clique para mover/selecionar alvo, perseguição automática e ataque ao aproximar.
- Três perfis de classe e habilidades já presentes: Disparo Tático, Toque Predatório e Ruptura Feral.
- Poções de vida/recurso, recolhimento por contato e drops probabilísticos dos inimigos.
- HUD Canvas inferior compartilhado pelas duas câmeras, com vida à esquerda, habilidades/atalhos ao centro, recurso à direita e XP em linha própria na base; poções usam os atalhos 4/5. A primeira pessoa adiciona retículo central.
- Arena com portal/catedral gótica de blockout, lua de geometria provisória, luzes quentes de tochas, luz vermelha no vitral, preenchimento azulado superior, bloom/vinheta e fog volumétrico.
- Save/load de posição, personagem, progressão e quantidade de poções.

Os salvamentos anteriores ao inventário (schema v1) são carregados com 3 poções de vida e 2 de recurso; os novos salvamentos usam schema v2 e gravam as quantidades atuais.

## Limites conhecidos

- É uma fatia jogável de protótipo, não uma versão final comercial.
- O cenário e o equipamento em primeira pessoa usam primitivas básicas do Unreal, não o kit artístico final de Santa Bruma. As marcas no piso são placeholders coloridos, não poças PBR com reflexos reais.
- A perseguição e o clique-para-mover funcionam apenas em espaço aberto; não há NavMesh, desvio inteligente de obstáculos ou pathfinding ainda.
- Inimigos usam proxies estáticos e não têm skeletal mesh, rig, animações ou comportamento tático.
- HUD inferior usa Canvas C++ como interface funcional inicial; a migração para UMG e os ícones/arte final dos slots continuam pendentes.
- Não há inventário/equipamentos, árvore de habilidades, campanha, diálogos, multiplayer ou menus completos.
- A primeira pessoa agora tem viewmodel geométrico e aiming por trace, mas ainda não tem mãos esqueléticas, animação de espada, ataque de magia em Niagara, câmera de impacto, áudio ou armas finais.
- Esta mudança ainda precisa de compilação UHT/UBT com UE 5.9 e validação visual/runtime. A CI de Node valida contratos de fonte, não substitui a build da Unreal.

## Próxima fase

1. Executar a build nativa em runner Windows com UE 5.9.
2. Homologar input, colisões, câmera, combate, drops e salvamento dentro do Editor.
3. Integrar meshes/rigs/animações originais/licenciados para braços, armas e kit gótico PBR; criar material de chão molhado/poças e vitrais emissivos.
4. Trocar perseguição direta por NavMesh e AIController.
5. Evoluir HUD Canvas para UMG e acrescentar inventário/equipamentos/campanha.
