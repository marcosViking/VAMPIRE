# Visão de arquitetura

## Estado

A fundação documental é complementada por uma primeira fatia vertical single-player na Godot 4.8.0. A gameplay 0.2.0 implementa perfil, combate local, inimigos, missão, HUD, progressão e save/load. Ainda não é arquitetura multiplayer de produção.

## Limites

- **Cliente de jogo:** câmeras, apresentação, input, movimento, HUD, feedback, efeitos e interação local.
- **Domínio local:** perfil e atributos das classes, vida, recursos, dano, cooldown, progressão e objetivos da sessão.
- **Inimigo:** entidade própria com vida, perseguição, ataque em alcance, morte idempotente e recompensa.
- **Persistência local:** SaveSystem com schema versionado, validação de classe/valores/posição e arquivo `user://`.
- **Servidor dedicado experimental:** export Linux headless que inicia somente o harness ENet de smoke e aceita dois clientes para validar conexão, rejeição de input inválido e sequência/posição autoritativa. Não hospeda a missão nem replica combate do jogo.
- **Backend futuro:** identidade, sessão, autoridade multiplayer de gameplay, persistência online e sincronização; fora da build 0.2.0.
- **Conteúdo e assets:** modelos, rigs, animações, áudio, UI, texto e manifests com origem/licença registrada.
- **Ferramentas e qualidade:** importação, validação, testes, profiling e pipeline de build.

## Princípios

1. Uma única entidade CharacterBody3D mantém movimento, vida, classe, recursos, XP e posição nas duas câmeras.
2. A câmera muda apresentação/controle, não cria estado paralelo.
3. Valores de dano, custo e recursos são validados no controlador local; no multiplayer de produção deverão ser recalculados/autorizados pelo servidor.
4. Inimigos concedem XP uma única vez; estado de morte impede ataques/recompensas duplicados.
5. Saves locais têm versão e rejeitam payload inválido; persistência online requer contratos/migrações e backend próprios.
6. Conteúdo narrativo, dados e assets do jogo devem ser originais ou ter licença documentada.

## Fluxo local da fatia vertical

Input → validação do jogador → ataque/habilidade → alvo inimigo → dano/morte → XP/recompensa → atualização do HUD → save local versionado.

## Fluxo multiplayer futuro

Input do cliente → validação de formato → comando ao servidor → autorização e validação de regras → atualização autoritativa/transacional → evento do resultado → atualização dos clientes.

O harness de dois clientes e o executável Linux dedicado validam apenas o transporte ENet e a autoridade de um round-trip sintético. Não transformam a gameplay 0.2.0 em multiplayer e não provam autenticação, combate sincronizado, reconexão, persistência online, segurança de sessão ou escala.
