# Modos de câmera — duas perspectivas, um jogo

## Objetivo

Definir duas formas de apresentar e controlar o mesmo RPG de ação 3D:

1. Câmera isométrica/aérea, inspirada na leitura de jogo de Diablo II.
2. Câmera em primeira pessoa, inspirada no enquadramento de Counter-Strike.

As referências descrevem perspectiva, enquadramento e leitura espacial. Não definem gênero, arsenal ou classe. A primeira pessoa não transforma o VAMPIRE em shooter.

## Princípio de estado único

As duas perspectivas devem utilizar:
- o mesmo personagem e ficha Storyteller;
- os mesmos atributos, habilidades, classe e poderes;
- o mesmo inventário, recursos e progressão;
- o mesmo mundo, NPCs, missões e persistência;
- a mesma autoridade de regras para dano, custos, cooldowns e efeitos.

Câmera não cria ficha, personagem, inventário, inimigos, missões ou regras paralelas.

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

## Prova técnica exigida na PR 02

- [ ] Cena representativa com personagem humano, vampiro e Lobisomem.
- [ ] Mesmo ambiente e mesma entidade nas duas perspectivas.
- [ ] Movimento, colisão e interação em ambas.
- [ ] Ataque humano com arma.
- [ ] Poder sobrenatural vampírico.
- [ ] Poder mágico/sobrenatural de Lobisomem e uma transformação.
- [ ] Troca de câmera sem duplicar ou resetar estado.
- [ ] Animações e VFX legíveis nas duas perspectivas.
- [ ] Benchmark de desempenho e leitura visual.
- [ ] Registro dos limites técnicos de cada engine candidata.

## Decisões pendentes

- A troca entre câmeras será permitida em qualquer momento ou em pontos seguros?
- Quais plataformas e dispositivos de entrada serão suportados?
- Quais opções de assistência e acessibilidade serão obrigatórias?
- Qual câmera será padrão na primeira inicialização?
- Quais limitações de animação/modelo de primeira pessoa são aceitáveis?

Essas decisões devem ser testadas, registradas e aprovadas, não inferidas das referências.
