# Cliente 3D — Godot Engine 4.8

Esta pasta contém o primeiro projeto executável do cliente 3D do **VAMPIRE — DARK WORLD**, desenvolvido com **Godot Engine 4.8**, conforme ADR-0001.

## Playtest 0.1.0

Versão experimental identificada em `project.godot` como `0.1.0-playtest.1`. O preset versionado em `export_presets.cfg` gera uma build Windows Desktop x86_64. A pipeline instala os templates oficiais da mesma versão da engine, importa o projeto, executa os smoke tests e publica um artefato temporário com hash SHA-256 e avisos de terceiros.

A exportação e o guia estão documentados em [docs/playtesting/PLAYTEST-0.1.0.md](../docs/playtesting/PLAYTEST-0.1.0.md). O preset é seguro para versionamento; não adicione credenciais, chaves de criptografia ou certificados a ele.

## Baseline narrativa e conteúdo

V5 é referência editorial interna somente para pesquisa e consistência do domínio Vampiro. A escolha não concede licença, afiliação oficial ou autorização de reprodução. As regras de ação em tempo real, os dados, a interface e os assets do jogo devem ser originais. Humanos e Lobisomens terão sistemas próprios do VAMPIRE; este protótipo não implementa regras de nenhuma edição nem mecânicas de classe.

## Protótipo incluído

- Projeto Godot versionado em project.godot, com versão registrada em .godot-version.
- Cena pequena de teste com chão, obstáculos e iluminação noturna.
- Um único CharacterBody3D para o personagem.
- Silhuetas low-poly procedurais e alternáveis para Humano, Vampiro e Lobisomem, sem duplicar a entidade lógica.
- Câmera isométrica/aérea com projeção ortogonal.
- Câmera em primeira pessoa com projeção em perspectiva.
- Alternância pela tecla V.
- Pivô isométrico desacoplado do yaw do personagem e reposicionado para acompanhar seu deslocamento.
- Movimento WASD e salto, usando a mesma entidade física nas duas perspectivas.
- Teste headless que verifica câmeras, entidade única, alternância, deslocamento e independência da rotação da câmera isométrica.
- Prova inicial ENet em processos Godot headless separados; o cliente envia intenção, o servidor rejeita vetor inválido, calcula posição e replica estado autoritativo.
- Pipeline Godot executa importação, testes de câmera/movimento/classes, boot headless e round-trip ENet no SHA exato da PR.

## Executar localmente

Requer Godot **4.8.0 stable**.

    godot --editor --path game
    godot --path game

Controles: WASD para mover, Espaço para pular, V para alternar perspectiva, 1 para Humano, 2 para Vampiro, 3 para Lobisomem, mouse para olhar na primeira pessoa e Esc para liberar o cursor. Clique com o botão esquerdo para capturar novamente o mouse no modo em primeira pessoa.

## Validar sem interface gráfica

    godot --headless --editor --path game --quit
    godot --headless --path game --script res://tests/dual_camera_smoke_test.gd
    godot --headless --path game --quit-after 8

### Prova de rede local

Com Godot 4.8.0 e Bash:

    bash game/tests/run_network_smoke.sh

O script inicia um servidor ENet ligado a 127.0.0.1 e outro processo Godot como cliente. O teste exige que o servidor rejeite intenção de movimento acima do limite, aceite a intenção válida, calcule posição e envie o estado pelo RPC de autoridade.

Este smoke test não é servidor exportado e não valida contas, sessões, matchmaking, reconexão, persistência, segurança de sessão, latência, perda de pacotes ou escala.

## Limites explícitos

Este protótipo comprova apenas estrutura inicial, duas câmeras sobre o mesmo personagem lógico, movimento básico, silhuetas procedurais placeholder e uma prova mínima de rede ENet entre dois processos. As silhuetas são primitivas geométricas, não assets finais. Ainda não implementa Skeleton3D, animação, modelos finais, personalização, ficha funcional, poderes, combate, IA, persistência, benchmark de renderizadores nem servidor multiplayer de produção.

O protótipo não é homologação de gameplay nem prova de desempenho em hardware-alvo.
