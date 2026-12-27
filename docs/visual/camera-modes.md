# Modos de câmera — VAMPIRE: DARK WORLD

## Invariante de produto

O jogo possui duas perspectivas para **o mesmo personagem**:

1. **Isométrica/aérea:** câmera ortográfica com leitura de espaço, inimigos, caminhos e objetivos.
2. **Primeira pessoa:** câmera em perspectiva, com visão próxima do personagem e suporte a braços/itens de apresentação.

Trocar perspectiva não cria outra ficha, inventário, posição, vida, recursos, cooldowns ou progressão.

## Implementação oficial Unreal 5.9

A classe C++ `AVDWCharacter` deriva de `ACharacter` e contém:
- `IsometricBoom` + `IsometricCamera`, com projeção ortográfica;
- `FirstPersonPivot` + `FirstPersonCamera`, com Field of View em perspectiva;
- seleção de câmera ativa sem destruir a outra;
- movimento relativo ao yaw da câmera;
- primeira pessoa com yaw do controlador e pitch isolado no pivô da câmera;
- o mesh de corpo inteiro é ocultado para o jogador na primeira pessoa.

A mesma entidade controla movimento, colisão, atributos, classe, combate e persistência. O view model final de mãos/armas e as animações ainda precisam ser entregues em assets/Blueprints.

## Controles de protótipo

| Ação | Tecla |
|---|---|
| Movimento | WASD |
| Olhar na primeira pessoa | Mouse |
| Pular | Espaço |
| Alternar câmera | V |
| Testar classe Humano/Vampiro/Lobisomem | 1 / 2 / 3 |
| Ataque básico | F |
| Habilidade da classe | Q |

Os atalhos de classe são ferramentas de protótipo, não a regra final de seleção de personagem.

## Requisitos de validação

- [x] Uma única classe C++ mantém as duas câmeras.
- [x] A câmera isométrica usa projeção ortográfica.
- [x] A primeira pessoa usa perspectiva e pivô de pitch dedicado.
- [x] O modo ativo alterna sem duplicar Pawn.
- [x] Movimento WASD relativo à orientação da câmera.
- [ ] Compilar no Unreal Engine 5.9.
- [ ] Testar alternância no mapa Unreal com personagem esquelético.
- [ ] Validar oclusão da câmera isométrica, zoom, colisão e conforto.
- [ ] Validar animação de corpo inteiro e braços/itens de primeira pessoa.
- [ ] Aprovar composição e legibilidade em build real.

## Histórico legado

O protótipo Godot em `game/` usava `CharacterBody3D`. Ele permanece congelado como referência de comportamento e regressão histórica; não é mais a implementação oficial.
