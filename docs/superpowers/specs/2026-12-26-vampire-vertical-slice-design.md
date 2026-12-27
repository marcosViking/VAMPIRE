# Design — VAMPIRE Vertical Slice 0.2.0

- **Data:** 2026-12-26
- **Estado:** implementação autorizada pela solicitação “implemente tudo pendente”.
- **Base:** Playtest 0.1.0, commit `ea28a9b42fba081ab8286567780a56a2cd42b3f4`.
- **Branch:** `feat/vertical-slice-0.2.0`.
- **Engine:** Godot 4.8.0, GDScript tipado, renderer Mobile.

## Intenção

Transformar a prova técnica de câmera/movimento numa primeira fatia vertical que possa ser jogada e avaliada: criar/selecionar uma das três classes, sobreviver a uma pequena missão numa arena, derrotar inimigos com combate e uma habilidade distinta, evoluir e salvar/retomar o personagem. A câmera isométrica e a primeira pessoa continuam a operar sobre a mesma entidade e o mesmo estado. A seleção de classe nesta build é um atalho de avaliação: mantém proporções de vida/recurso e cooldowns, sem definir uma mecânica final de troca.

## Abordagens consideradas

1. **Continuar apenas com protótipos isolados:** baixo risco, mas não entrega uma sessão jogável nem valida o loop central.
2. **Acumular todo o gameplay em `player_controller.gd`/ `main.gd`:** rápido no começo, mas mistura estado, combate, IA, save e apresentação e torna regressões difíceis.
3. **Fatia vertical modular (escolhida):** perfil de personagem e persistência em módulos tipados; inimigo com IA própria; o controlador do jogador coordena locomoção/combate; HUD/objetivo ficam na cena principal. É o menor conjunto que testa um loop integrado sem criar arquitetura de produção prematura.

## Experiência da versão

```text
VAMPIRE — DARK WORLD
Missão: Limpe a arena
Humano / Vampiro / Lobisomem     Nível 1 — XP 0/100
Vida [██████████]                Recurso [███████]
Inimigos restantes: 3

WASD mover | Espaço pular | V câmera | F ataque | Q habilidade
1/2/3 classe | C ficha | F5 salvar | F9 carregar
```

1. O jogador começa na arena com três Sentinelas Corrompidas.
2. Move-se e alterna as duas câmeras sem duplicar personagem/estado.
3. Ataque básico causa dano corpo a corpo.
4. A habilidade de classe tem custo/efeito independente:
   - **Humano — Disparo Tático:** golpe de precisão à distância contra o inimigo elegível mais próximo.
   - **Vampiro — Toque Predatório:** dano próximo e recuperação de vida.
   - **Lobisomem — Ruptura Feral:** dano em área e estado feral temporário de gameplay que aumenta velocidade/dano corpo a corpo; transformação visual não integra esta build.
5. Cada inimigo derrotado concede experiência; ao atingir 100 XP o personagem sobe de nível, melhora atributos derivados e recupera parte dos recursos.
6. A ficha mostra atributos/recursos; salvar/carregar preserva classe, nível, XP, vida, recurso e posição.
7. Derrotar os três inimigos conclui a missão local.

## Objetivos

- Implementar um perfil tipado para as três classes, atributos e recursos.
- Implementar inimigo 3D com vida, perseguição, ataque em alcance e morte.
- Implementar ataque básico, habilidades por classe, custos, cooldowns, feedback e recompensa.
- Implementar HUD com vida/recurso/XP/objetivo/alvo e painel de ficha.
- Implementar missão curta, progressão e persistência local versionada.
- Expandir os testes headless e CI para validar dano, habilidades, morte/XP, save/load, câmera e estado único.
- Exportar uma build Windows debug de teste 0.2.0 após todos os checks passarem.

## Não objetivos desta versão

- Não tentar entregar todo o jogo comercial nem fingir que PRs 03–17 estão integralmente concluídas.
- Não criar multiplayer público/servidor de produção, contas, matchmaking, reconexão, anti-cheat ou persistência online.
- Não criar cinco mapas completos, modelos/rigs/animações finais, captura de movimento, áudio/voz ou dublagem.
- Não reproduzir fórmulas, textos, fichas, listas, arte ou cenário protegido de terceiros.
- Não afirmar benchmark/homologação em hardware físico sem executar nesses equipamentos.
- Não mesclar PRs existentes nem publicar release de produção.

## Arquitetura e contratos

- `game/scripts/character_profile.gd`: classe `VampireCharacterProfile`, fornece defaults de classe, atributos e nomes de recursos.
- `game/scripts/save_system.gd`: classe `VampireSaveSystem`, persiste payload versionado em `user://saves/character.cfg`, valida dados ao carregar.
- `game/scripts/enemy_controller.gd`: classe `VampireEnemyController`, `health`, `take_damage(amount, source)`, sinal `died(enemy)`, IA de perseguição/ataque.
- `game/scenes/enemy.tscn`: CharacterBody3D e colisão para sentinela.
- `game/scripts/player_controller.gd`: permanece a entidade única; expõe `take_damage`, `attack_nearby`, `activate_class_ability`, `gain_experience`, `save_character`, `load_character`; emite sinais para HUD.
- `game/scripts/main.gd`: arena, missão de três inimigos, HUD e ficha.
- `game/tests/gameplay_vertical_slice_test.gd`: teste de integração headless.
- Node tests verificam os contratos, a documentação e a execução do novo smoke test no workflow.

## Limites e gates externos

A decisão V5 é referência editorial interna somente para o domínio Vampiro. Humanos e Lobisomens mantêm regras originais. A licença/afiliações e os direitos de marcas, cenário e elementos identificadores de terceiros não são concedidos pela decisão editorial; os itens sem comprovação continuam bloqueados para publicação. A homologação da bíblia narrativa/ficha, revisão independente, visual em hardware e benchmark Mobile/Compatibility exigem evidência humana/externa. Multiplayer de produção exige arquitetura e validação dedicadas.

## Critérios de aceite

- [x] Perfil das três classes fornece valores e atributos distintos e testáveis.
- [x] Jogador recebe dano, ataca inimigos e usa uma habilidade por classe com custos/efeitos corretos.
- [x] Sentinela produz intenção de perseguição, ataca dentro do alcance, morre e recompensa XP uma única vez.
- [x] HUD e ficha refletem vida, recurso, XP, atributos e objetivo reais.
- [x] A missão conclui após três alvos e concede 25 XP por alvo mais 50 XP de conclusão.
- [x] Progressão sobe de nível, atualiza atributos/recursos e limita XP no nível 99.
- [x] Save/load valida schema, tipos, classe, nome, controles Unicode, recursos e posição.
- [x] Testes Godot/Node, import, boot, câmera, gameplay, missão, HUD e ENet aprovados na CI no HEAD validado.
- [x] Export Windows 0.2.0, manifesto, avisos e hashes verificados.
- [x] Executável Windows exportado executado em runner Windows nativo com smoke de câmera, gameplay e boot.
- [ ] Teste manual em Windows físico/hardware final, benchmark, revisão independente e gates legais.
