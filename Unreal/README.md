# Unreal prototype — primeira fatia jogável

## Objetivo

Esta entrega adiciona uma arena de combate original inspirada no fluxo de ação isométrico de ARPGs clássicos: clicar para deslocar/selecionar um inimigo, aproximar-se, atacar, usar habilidades, recolher poções e ganhar experiência. Não reproduz mapas, personagens, arte, áudio ou textos de Diablo II.

## Como executar no Unreal Engine 5.9

1. Abra o projeto `Unreal/VampireDarkWorld.uproject`.
2. Gere os arquivos de projeto C++ se o Unreal solicitar.
3. Compile `VampireDarkWorldEditor` em Win64 / Development.
4. Abra um nível vazio ou um nível de teste sem `PlayerStart` e pressione Play.
5. O GameMode gera automaticamente o blockout de Santa Bruma, o ponto de início, quatro inimigos, tochas e poções. Se o nível já tiver um `PlayerStart`, ele é tratado como um nível autoral e o blockout automático não será criado.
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
| V | Alternar câmera isométrica / primeira pessoa |
| F5 / F9 | Salvar / carregar personagem |

## Loop de jogo implementado

- Arena de blockout com piso, perímetro, colunas, fog e iluminação atmosférica.
- Personagem visível por meshes básicos do próprio Unreal; silhuetas provisórias, sem rig ou animação final.
- Quatro inimigos com perseguição direta, ataques, vida, morte e recompensa de XP.
- Clique para mover/selecionar alvo, perseguição automática e ataque ao aproximar.
- Três perfis de classe e habilidades já presentes: Disparo Tático, Toque Predatório e Ruptura Feral.
- Poções de vida/recurso, recolhimento por contato e drops probabilísticos dos inimigos.
- HUD Canvas com vida, recurso, nível, XP, poções, alvo e objetivos.
- Save/load de posição, personagem, progressão e quantidade de poções.

Os salvamentos anteriores ao inventário (schema v1) são carregados com 3 poções de vida e 2 de recurso; os novos salvamentos usam schema v2 e gravam as quantidades atuais.

## Limites conhecidos

- É uma fatia jogável de protótipo, não uma versão final comercial.
- O cenário usa primitivas básicas do Unreal, não o kit artístico final de Santa Bruma.
- A perseguição e o clique-para-mover funcionam apenas em espaço aberto; não há NavMesh, desvio inteligente de obstáculos ou pathfinding ainda.
- Inimigos usam proxies estáticos e não têm skeletal mesh, rig, animações ou comportamento tático.
- HUD usa Canvas C++ como interface funcional inicial; não é ainda o HUD UMG de produção.
- Não há inventário/equipamentos, árvore de habilidades, campanha, diálogos, multiplayer ou menus completos.
- A câmera alternativa em primeira pessoa continua experimental e não tem animações de braços/armas.
- Esta mudança ainda precisa de compilação UHT/UBT com UE 5.9 e validação visual/runtime. A CI de Node valida contratos de fonte, não substitui a build da Unreal.

## Próxima fase

1. Executar a build nativa em runner Windows com UE 5.9.
2. Homologar input, colisões, câmera, combate, drops e salvamento dentro do Editor.
3. Integrar meshes/rigs/animações originais/licenciados e kit gótico PBR.
4. Trocar perseguição direta por NavMesh e AIController.
5. Evoluir HUD Canvas para UMG e acrescentar inventário/equipamentos/campanha.
