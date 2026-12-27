# Cliente 3D — Godot Engine 4.8

Esta pasta contém o cliente 3D do **VAMPIRE — DARK WORLD**, desenvolvido com Godot Engine 4.8.

## Visual Alpha 0.3.0

Versão experimental `0.3.0-visual-alpha.1`. O preset `export_presets.cfg` produz Windows Desktop x86_64. A pipeline valida importação Godot, câmera, gameplay, campanha, boot, ENet local, exportação, manifesto, checksums e execução headless do binário exportado em Windows.

## Conteúdo visual e jogável

- Uma entidade CharacterBody3D com câmera isométrica e primeira pessoa.
- View models de mãos/equipamento específicos para Humano, Vampiro e Lobisomem.
- Cidade gótica com catedral, torres, rosácea, portão ogival, casas, lampiões, fonte, cemitério, paralelepípedos e poças.
- Céu procedural noturno, lua, névoa, luz fria, pontos quentes, glow e gradação.
- Materiais procedurais de pedra e piso; metal, tecido e vitrais emissivos.
- Identidade visual mais detalhada para as três classes e para a Sentinela Corrompida.
- Humano: Disparo Tático; Vampiro: Toque Predatório; Lobisomem: Ruptura Feral com apresentação feral temporária.
- Ataque básico, vida, recursos, experiência, missão, HUD, ficha e save/load local.
- Cinco regiões e quinze missões na campanha; a primeira região recebeu a reconstrução gótica mais completa.

## Executar

Requer Godot **4.8.0 stable**.

    godot --editor --path game
    godot --path game

Trocar classe é um atalho de avaliação desta build: preserva a proporção atual de vida e recurso, mantém os cooldowns ativos e conserva nível/XP. Não representa uma mecânica final de troca de classe. Trocar câmera mantém a mesma entidade e os mesmos dados.

Controles:
- WASD mover; Espaço pular.
- V alternar perspectiva.
- 1/2/3 Humano/Vampiro/Lobisomem.
- F ataque básico; Q habilidade.
- C abrir ficha; F5 salvar; F9 carregar.
- Mouse olhar na primeira pessoa; clique esquerdo capturar cursor; Esc liberar.

## Testes headless

    godot --headless --editor --path game --quit
    godot --headless --path game --script res://tests/dual_camera_smoke_test.gd
    godot --headless --path game --script res://tests/visual_presentation_test.gd
    godot --headless --path game --script res://tests/gameplay_vertical_slice_test.gd
    godot --headless --path game --script res://tests/campaign_system_test.gd
    bash game/tests/run_network_smoke.sh

O smoke ENet é uma prova local de transporte/autoridade com dois processos, não multiplayer de produção.

## Limites

A direção visual está em reconstrução. A área gótica é a primeira fatia visual; as outras regiões ainda precisam de revisão equivalente. Os modelos de personagem e inimigo são malhas procedurais compostas, não modelos finais esculturados/rigados. Ainda faltam animações esqueléticas, áudio, VFX finais, inventário, equipamentos funcionais, criador completo de personagem, diálogos, NPCs, missões narrativas, IA avançada, multiplayer de gameplay, homologação visual manual e benchmark no hardware-alvo.

Esta build é experimental, sem assinatura digital e sem homologação de hardware.
