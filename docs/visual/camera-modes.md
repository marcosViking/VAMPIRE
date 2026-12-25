# Modos de câmera — duas perspectivas, um jogo

## Objetivo

Definir duas formas de apresentar e controlar o mesmo RPG de ação 3D:

1. Câmera isométrica/aérea, inspirada na leitura de jogo de Diablo II.
2. Câmera em primeira pessoa, inspirada somente no enquadramento de Counter-Strike.

As referências descrevem perspectiva, enquadramento e leitura espacial. Não definem gênero, arsenal ou classe. A primeira pessoa não transforma o VAMPIRE em shooter.

**Engine oficial:** Godot Engine 4.8, conforme ADR-0001.

## Princípio de estado único

As duas perspectivas devem utilizar:
- o mesmo personagem e ficha Storyteller;
- os mesmos atributos, habilidades, classe e poderes;
- o mesmo inventário, recursos e progressão;
- o mesmo mundo, NPCs, missões e persistência;
- a mesma autoridade de regras para dano, custos, cooldowns e efeitos.

Câmera não cria ficha, personagem, inventário, inimigos, missões ou regras paralelas.

## Implementação-alvo na Godot 4.8

- Um único CharacterBody3D/entidade jogável e uma única fonte de estado de gameplay.
- Componentes/rigs de câmera independentes com Camera3D para perspectiva isométrica/aérea e primeira pessoa.
- A câmera isométrica usará projeção ortogonal como ponto de partida; a câmera em primeira pessoa usará projeção em perspectiva.
- A troca de modo modifica apresentação, enquadramento e esquema de controle, mas não cria nem substitui a entidade lógica do personagem.
- A primeira pessoa poderá utilizar braços/mãos e meshes de apresentação próprios, mas eles devem permanecer vinculados ao mesmo personagem, animação, inventário, ações e autoridade de gameplay.
- Skeleton3D e o sistema de animação da Godot serão avaliados para rig, corpo inteiro, roupas em camadas e transformações.
- GDScript tipado será a linguagem inicial para gameplay e integração com cenas. C# não será dependência inicial; código nativo via GDExtension só será considerado após profiling ou necessidade técnica comprovada.
- Resources tipados serão usados para catálogos e configurações versionáveis; cenas e nós serão organizados em componentes reutilizáveis.
- A interface recebe os mesmos dados do personagem, alterando somente o layout contextual por câmera.

## Estado do protótipo técnico

O projeto executável da PR 02 contém um protótipo em `game/scenes/player.tscn` e `game/scripts/player_controller.gd`: um único CharacterBody3D, uma câmera ortogonal para o modo isométrico/aéreo e uma câmera em perspectiva para primeira pessoa. A tecla V alterna entre elas sem criar uma segunda entidade. O movimento WASD usa a orientação da câmera ativa. O pivô da câmera isométrica é top-level: acompanha a posição do personagem sem herdar seu yaw, evitando girar a visão aérea quando o corpo muda de orientação.

O teste `game/tests/dual_camera_smoke_test.gd` valida a presença das duas câmeras, suas projeções, a exclusividade da câmera ativa, a permanência de uma única entidade lógica, o deslocamento do personagem e o desacoplamento entre yaw do personagem e orientação da câmera isométrica. A CI executa essa validação no SHA exato de cada atualização da PR; o resultado vigente deve ser consultado nos checks do HEAD atual. Essa validação técnica não substitui inspeção visual em ambiente gráfico e homologação visual do enquadramento e dos controles, nem homologação de animação, combate e acessibilidade, benchmark de renderer ou teste multiplayer.

## Estratégia inicial de renderização

- Começar o protótipo com renderer Mobile.
- Medir o renderer Compatibility no mesmo hardware/cena para ampliar compatibilidade com GPUs antigas.
- Considerar Forward+ somente quando recursos visuais necessários justificarem seus requisitos.
- Registrar FPS, frame time, CPU, GPU, memória e qualidade visual por perfil de hardware.

## Modo isométrico/aéreo

**Referência:** Diablo II, apenas como referência de perspectiva e composição.

Requisitos:
- Câmera elevada e inclinada, com personagem completo visível.
- Leitura clara de cenário, inimigos, obstáculos, áreas de efeito e caminhos.
- Movimento e seleção de alvos adequados à distância de câmera.
- Animações de ataque, conjuração, esquiva e transformação devem ser legíveis em escala reduzida.
- Interface contextual e HUD sem encobrir a área de jogo.
- Suporte a zoom e limites de câmera definidos pelo design de níveis.

O combate continua em tempo real; não introduzir turnos ou rolagens como loop obrigatório.

## Modo em primeira pessoa

**Referência:** Counter-Strike, somente para o ponto de vista e enquadramento em primeira pessoa.

Requisitos:
- Câmera posicionada no ponto de vista do personagem.
- Movimento e interação em proximidade.
- Mãos, armas, itens e efeitos sobrenaturais em primeiro plano, conforme a classe.
- Leitura clara de espaço, obstáculos, portas, NPCs e ameaças.
- Animações e efeitos que não bloqueiem excessivamente a visão.
- Opções de sensibilidade, campo de visão, balanço de câmera, movimento reduzido e acessibilidade.

A identidade de combate permanece a mesma:
- Humanos apresentam armas e equipamentos.
- Vampiros apresentam conjuração, Disciplinas e efeitos sobrenaturais.
- Lobisomens apresentam magia, dons, transformações e poderes próprios.

Não presumir que todas as classes utilizam armas de fogo ou que primeira pessoa exige mira balística.

## Alternância e continuidade

A alternância de perspectiva é um objetivo de produto, mas a troca instantânea precisa ser comprovada em protótipo.

Critérios:
- Trocar câmera não teletransporta, cura, recarrega, altera recursos ou cancela estado de combate.
- Alvo, orientação, movimento e ação em andamento devem ter transição previsível.
- A troca não cria vantagem indevida nem muda hitboxes, alcance ou resultado mecânico.
- A animação de corpo inteiro e o modelo de primeira pessoa representam o mesmo personagem.
- Se uma ação não puder ser interrompida com segurança, a troca deve aguardar um ponto de transição definido e explicado ao jogador.

## Interação e HUD por modo

A ficha Storyteller completa permanece disponível fora da ação. Durante a partida, cada câmera utiliza HUD contextual:
- isométrico: leitura de vida/recursos, habilidades, alvo e área;
- primeira pessoa: vida/recursos, habilidades, interação e informação mínima que não encubra visão.

Os nomes, valores e indicadores vêm do mesmo estado autoritativo. Efeitos visuais não podem ser a única forma de comunicar cooldown, recurso, dano ou condição.

## Prova técnica exigida

- [ ] Cena representativa com personagem humano, vampiro e Lobisomem.
- [x] Mesmo ambiente de protótipo e mesma entidade lógica nas duas perspectivas (protótipo técnico inicial).
- [ ] Movimento, colisão e interação em ambas.
- [ ] Ataque humano com arma.
- [ ] Poder sobrenatural vampírico.
- [ ] Poder mágico/sobrenatural de Lobisomem e uma transformação.
- [x] Troca de câmera sem duplicar a entidade lógica, verificada por smoke test.
- [x] Pivô isométrico acompanha a posição sem herdar o yaw do personagem, verificado por teste de regressão.
- [ ] Animações e VFX legíveis nas duas perspectivas.
- [ ] Benchmark Mobile versus Compatibility e leitura visual.
- [ ] Benchmark de memória, frame time e desempenho em hardware-alvo.
- [ ] Validação de export headless para servidor dedicado.

## Decisões de produto ainda pendentes

- A troca entre câmeras será permitida em qualquer momento ou em pontos seguros?
- Quais plataformas e dispositivos de entrada serão suportados?
- Quais opções de assistência e acessibilidade serão obrigatórias?
- Qual câmera será padrão na primeira inicialização?
- Quais limitações de animação/modelo de primeira pessoa são aceitáveis?

Essas decisões devem ser testadas, registradas e aprovadas, não inferidas das referências.
