# Cliente 3D — Godot Engine 4.8

Esta pasta contém o projeto executável do cliente 3D do **VAMPIRE — DARK WORLD**, desenvolvido com Godot Engine 4.8.

## Visual Alpha 0.3.0

Versão experimental `0.3.0-visual-alpha.1`. O preset versionado `export_presets.cfg` gera Windows Desktop x86_64. A pipeline valida Node, importação Godot, câmeras, gameplay, boot, ENet local e exportação; o pacote inclui guia, avisos de terceiros e SHA-256.

## Conteúdo jogável incluído

- Um único CharacterBody3D e duas câmeras, isométrica ortogonal e primeira pessoa em perspectiva.
- Perfis de classe e atributos originais para Humano, Vampiro e Lobisomem.
- Ataque básico corpo a corpo.
- Humano: Disparo Tático (dano de precisão à distância, consome Foco).
- Vampiro: Toque Predatório (dano próximo, consome Sangue e recupera vida).
- Lobisomem: Ruptura Feral (dano em área, consome Fúria e ativa estado feral temporário que aumenta velocidade/dano; sem transformação visual nesta build).
- Três Sentinelas Corrompidas com perseguição, ataque, vida e recompensa de XP.
- Missão de eliminação, progressão por nível, HUD e painel de ficha.
- Nome de personagem e salvamento/carregamento local schema v2.
- Balanço procedural de braços e pernas para leitura provisória de movimento.
- Preset Linux Dedicated Server com entrypoint headless para smoke ENet de dois clientes, limitado a `127.0.0.1`; não aceita conexões remotas nem é servidor de gameplay de produção.

## Executar

Requer Godot **4.8.0 stable**.

    godot --editor --path game
    godot --path game

Controles:
- WASD: mover; Espaço: pular.
- V: alternar perspectiva.
- 1/2/3: Humano/Vampiro/Lobisomem.
- F: ataque básico; Q: habilidade da classe.
- C: abrir/fechar ficha; F5: salvar; F9: carregar.
- Mouse: olhar na primeira pessoa; clique esquerdo captura cursor; Esc libera.

Trocar classe é um atalho de avaliação desta build: preserva a proporção atual de vida e recurso, mantém os cooldowns ativos e conserva nível/XP. Não representa uma mecânica final de troca de classe. Trocar câmera mantém a mesma entidade e os mesmos dados.

## Testes headless

    godot --headless --editor --path game --quit
    godot --headless --path game --script res://tests/dual_camera_smoke_test.gd
    godot --headless --path game --script res://tests/gameplay_vertical_slice_test.gd
    godot --headless --path game --quit-after 8
    bash game/tests/run_network_smoke.sh

O smoke ENet continua uma prova local com dois processos. Não é funcionalidade multiplayer de produção.

## Limites

Ainda não existem modelos, rigs, animações, VFX ou áudio finais; inventário/equipamentos; criador completo de ficha; NPCs além das sentinelas; IA avançada; missões narrativas; cinco mapas; save online; servidor dedicado; contas, matchmaking ou reconexão; benchmark Mobile/Compatibility; homologação de hardware ou produção.

As formas de classe e inimigo são primitivas procedurais temporárias. O sistema de combate usa valores iniciais para playtest, não balanceamento final.
