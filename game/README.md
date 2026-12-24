# Cliente 3D — Godot Engine 4.8

Esta pasta contém o primeiro projeto executável do cliente 3D oficial do **VAMPIRE — DARK WORLD**, desenvolvido com **Godot Engine 4.8**, conforme a ADR-0001.

## Protótipo incluído

- Projeto Godot versionado em `project.godot`, com versão registrada em `.godot-version`.
- Cena pequena de teste com chão, obstáculos e iluminação noturna.
- Um único `CharacterBody3D` para o personagem.
- Câmera isométrica/aérea com projeção ortogonal.
- Câmera em primeira pessoa com projeção em perspectiva.
- Alternância pela tecla `V`, sem substituir nem duplicar o personagem.
- Pivô isométrico desacoplado do yaw do personagem e reposicionado para acompanhar seu deslocamento.
- Movimento WASD e salto, usando a mesma entidade física nas duas perspectivas.
- Teste headless que verifica as duas câmeras, a entidade única, a alternância, o deslocamento e a independência da rotação da câmera isométrica.
- Pipeline Godot executa importação, smoke test e boot headless no SHA exato de cada atualização da PR; consulte os checks do HEAD atual para o resultado vigente.

## Executar localmente

Requer Godot **4.8.0 stable**.

```bash
godot --editor --path game
godot --path game
```

Controles: WASD para mover, Espaço para pular, V para alternar perspectiva, mouse para olhar na primeira pessoa e Esc para liberar o cursor. Clique com o botão esquerdo para capturar novamente o mouse no modo em primeira pessoa.

## Validar sem interface gráfica

```bash
godot --headless --editor --path game --quit
godot --headless --path game --script res://tests/dual_camera_smoke_test.gd
godot --headless --path game --quit-after 8
```

A CI instala Godot 4.8 e executa os três comandos acima, além dos testes Node.js de fundação.

## Limites explícitos

Este protótipo comprova somente a estrutura inicial do projeto, as duas câmeras sobre o mesmo personagem lógico e a movimentação básica. Ainda não implementa Skeleton3D, animação, modelos finais, personalização, ficha funcional, poderes, combate, IA, persistência, benchmark de renderizadores nem multiplayer dedicado.

O protótipo não deve ser apresentado como homologação de gameplay nem como prova de desempenho em hardware-alvo.
