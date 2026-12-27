# Visual Pass 0.3.0 — Cidade Velha de Santa Bruma

## Objetivo

Transformar a primeira região jogável do VAMPIRE – DARK WORLD em uma cena gótica legível e atmosférica, sem interromper o loop de combate, a campanha, o salvamento ou a alternância de câmera.

## Direção aplicada

- Pedra escura e envelhecida com padrão procedural de blocos e juntas.
- Piso de paralelepípedos com variação, juntas e brilho úmido.
- Metal escurecido, ferro de cemitério, tecido vinho/preto e vitrais emissivos.
- Céu noturno procedural, lua avermelhada, luz direcional fria, névoa e glow moderado.
- Pontos de luz âmbar em lampiões para orientar a leitura do espaço.
- Focal point ao norte: nave e torres da catedral, rosácea, janelas ogivais e portal.
- Moldura urbana: casas medievais, sacadas, portão ogival, fonte, túmulos, cercas, poças e balizadores.

## Personagens

- Humano: túnica, peitoral, ombreiras, braçadeiras, botas, bainha e equipamento de primeira pessoa.
- Vampiro: casaco longo, forro vinho, gola alta, capa, medalhão, olhos emissivos e presas; mão/orbe de sangue em primeira pessoa.
- Lobisomem: tronco ampliado, focinho, mandíbula, orelhas, presas, juba, patas e garras; estado feral aumenta a silhueta e adiciona aura.
- Sentinela: armadura segmentada, elmo, chifres, manto, lâmina e núcleo emissivo pulsante.

A câmera isométrica e a primeira pessoa usam a mesma entidade lógica, a mesma classe, os mesmos dados e a mesma progressão. O view model de primeira pessoa é anexado à câmera e não cria um segundo personagem.

## Implementação

| Arquivo | Responsabilidade |
|---|---|
| **game/scripts/gothic_visuals.gd** | Materiais e construtores reutilizáveis de elementos góticos. |
| **game/scripts/campaign_world.gd** | Cenografia regional e composição da Cidade Velha. |
| **game/scripts/main.gd** | Céu, lua, luzes, gradação e HUD. |
| **game/scripts/character_visual.gd** | Avatares de classe, view models e estado feral. |
| **game/scripts/enemy_controller.gd** | Apresentação da Sentinela Corrompida. |
| **game/tests/visual_presentation_test.gd** | Smoke test estrutural de cenário, avatares e view models. |

## Critérios de aceite automatizados

- [x] A cena gótica instancia catedral, rosácea, torres, portão, casas, lampiões, fonte e cemitério.
- [x] A classe Humano possui armadura e equipamento visível.
- [x] A classe Vampiro possui capa, detalhes faciais e apresentação do poder em primeira pessoa.
- [x] A classe Lobisomem possui anatomia bestial, garras e estado feral visual.
- [x] As três classes possuem view model próprio na primeira pessoa.
- [x] A Sentinela possui componentes de armadura, núcleo, elmo, chifres e manto.
- [x] O teste visual é executado pela CI e pelo pipeline de playtest.
- [ ] Inspeção gráfica manual em Windows com mouse/teclado.
- [ ] Aprovação de direção de arte e composição em resolução-alvo.
- [ ] Avaliação de desempenho em hardware mínimo.
- [ ] Substituição progressiva das malhas procedurais por modelos 3D artísticos, rigados e animados.

## Limitações e transparência

Esta versão é uma reconstrução procedural de primeira passagem. Os elementos são malhas criadas em tempo de execução, com materiais e composição mais ricos do que os placeholders anteriores, mas ainda não equivalem a assets finais produzidos por modeladores e artistas. A Cidade Velha é a região de demonstração; as outras regiões continuam abaixo deste nível de composição. O smoke test confirma presença estrutural e inicialização, não beleza subjetiva, fidelidade visual nem desempenho.
