# Cliente 3D — Godot Engine 4.8

Esta pasta contém o primeiro projeto executável do cliente 3D oficial do **VAMPIRE — DARK WORLD**, desenvolvido com **Godot Engine 4.8**, conforme a ADR-0001.

## Protótipo incluído

- Projeto Godot versionado em `project.godot`, com versão registrada em `.godot-version`.
- Cena pequena de teste com chão, obstáculos e iluminação noturna.
- Um único `CharacterBody3D` para o personagem.
- Silhuetas low-poly procedurais e alternáveis para Humano, Vampiro e Lobisomem, sem duplicar a entidade lógica.
- Câmera isométrica/aérea com projeção ortogonal.
- Câmera em primeira pessoa com projeção em perspectiva.
- Alternância pela tecla `V`, sem substituir nem duplicar o personagem.
- Pivô isométrico desacoplado do yaw do personagem e reposicionado para acompanhar seu deslocamento.
- Movimento WASD e salto, usando a mesma entidade física nas duas perspectivas.
- Teste headless que verifica as duas câmeras, a entidade única, a alternância, o deslocamento e a independência da rotação da câmera isométrica.
- Prova inicial ENet executada com servidor e cliente em processos Godot headless separados; o cliente envia intenção, o servidor rejeita um vetor inválido, calcula a posição e replica o estado autoritativo.
- Pipeline Godot executa importação, testes das câmeras/movimento, boot headless e round-trip ENet no SHA exato de cada atualização da PR; consulte os checks do HEAD atual para o resultado vigente.

## Executar localmente

Requer Godot **4.8.0 stable**.

```bash
godot --editor --path game
godot --path game
```

Controles: WASD para mover, Espaço para pular, V para alternar perspectiva, 1 para Humano, 2 para Vampiro, 3 para Lobisomem, mouse para olhar na primeira pessoa e Esc para liberar o cursor. Clique com o botão esquerdo para capturar novamente o mouse no modo em primeira pessoa.

## Validar sem interface gráfica

```bash
godot --headless --editor --path game --quit
godot --headless --path game --script res://tests/dual_camera_smoke_test.gd
godot --headless --path game --quit-after 8
```

A CI instala Godot 4.8 e executa os comandos acima, além dos testes Node.js de fundação e da prova de rede abaixo.

### Prova de rede local

Com Godot 4.8.0 e Bash disponíveis:

```bash
bash game/tests/run_network_smoke.sh
```

O script inicia um servidor ENet ligado a `127.0.0.1` e outro processo Godot como cliente. O teste exige que o servidor rejeite uma intenção de movimento acima do limite, aceite a intenção válida, calcule a nova posição e envie o estado pelo RPC reservado à autoridade do servidor.

Este smoke test não é um servidor exportado, não cria contas/sessões e não valida matchmaking, reconexão, persistência, segurança de sessão, latência, perda de pacotes ou escala. Esses itens continuam no escopo de engenharia multiplayer.

## Limites explícitos

Este protótipo comprova a estrutura inicial do projeto, as duas câmeras sobre o mesmo personagem lógico, a movimentação básica, silhuetas procedurais placeholder das três classes e um round-trip de rede ENet autoritativo mínimo entre dois processos headless. As silhuetas são primitivas geométricas para validar proporção e leitura inicial; não são assets finais. Ainda não implementa Skeleton3D, animação, modelos finais, personalização, ficha funcional, poderes, combate, IA, persistência, benchmark de renderizadores nem servidor multiplayer de produção.

O protótipo não deve ser apresentado como homologação de gameplay nem como prova de desempenho em hardware-alvo.
