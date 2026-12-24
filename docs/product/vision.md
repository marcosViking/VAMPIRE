# Visão do produto

## Identidade
- **Repositório:** VAMPIRE
- **Produto:** VAMPIRE — DARK WORLD
- **Referência de universo:** Vampiro: A Máscara / Mundo das Trevas, sujeita à definição formal da edição e à confirmação de licenciamento.
- **Gênero:** RPG de ação e horror sobrenatural 3D.
- **Classes jogáveis:** Humanos, Vampiros e Lobisomens.
- **Câmeras:** duas perspectivas planejadas para o mesmo jogo: isométrica/aérea e primeira pessoa.
- **Modos previstos:** single-player e multiplayer.
- **Mapas:** planejamento inicial de cinco mapas; quantidade e ordem dependem de validação de escopo.

## Experiência central
Criar um personagem detalhado em uma ficha no formato Storyteller, escolher uma das três classes, explorar um mundo sombrio, desenvolver capacidades próprias, enfrentar ameaças em tempo real e participar de conflitos entre forças humanas e sobrenaturais.

## Classes e identidade de combate
- **Humanos:** utilizam armas e equipamentos; sua progressão se apoia em atributos, treinamento, habilidades, preparação e recursos.
- **Vampiros:** utilizam magia e poderes sobrenaturais vampíricos, organizados em Disciplinas e catálogos próprios; Sangue é um recurso central conforme o ruleset.
- **Lobisomens:** utilizam magia, dons e poderes sobrenaturais próprios, com transformações e identidade espiritual conforme o ruleset.
- As classes não são modos de câmera. A perspectiva não altera a classe nem a identidade de combate.

## Duas perspectivas, um único jogo
1. **Isométrica/aérea:** leitura ampla do cenário, personagem e inimigos, exploração e combate com visão tática.
2. **Primeira pessoa:** ponto de vista do personagem, exploração próxima e interação imersiva.

A referência a Counter-Strike descreve somente o enquadramento de primeira pessoa. Não define o gênero de combate e não transforma VAMPIRE em um shooter. A referência a Diablo II descreve somente a perspectiva e a leitura isométrica.

As duas câmeras devem compartilhar personagem, atributos, ficha, inventário, recursos, missões, progressão e mundo persistente. A possibilidade de alternar perspectivas sem reiniciar a partida será validada tecnicamente na PR 02 e na PR 03.

## Pilares
1. **Identidade de classe clara:** arsenal humano, poderes vampíricos e magia/transformação de Lobisomem.
2. **Ação legível:** movimento, câmera, combate e feedback responsivos em tempo real.
3. **Criação Storyteller:** personagem detalhado, com atributos, habilidades, antecedentes, vantagens, defeitos, história e seções específicas da classe.
4. **Mundo reativo:** NPCs, locais, facções e missões respondem às ações relevantes.
5. **Multiplayer íntegro:** o servidor valida ações e resultados que afetam outros jogadores ou estado persistente.
6. **Produção sustentável:** validar uma fatia vertical antes de multiplicar mapas, inimigos, poderes e assets.

## Fora do escopo inicial
- Reproduzir uma mesa de RPG, VTT ou resolução por turnos como loop principal.
- Transformar a perspectiva em primeira pessoa em um compromisso com gênero shooter.
- Importar o runtime do MestreRPG.
- Construir cinco mapas completos antes de validar sistemas compartilhados.
- Escolher engine ou provedor multiplayer por conveniência sem ADR.
- Reproduzir conteúdo protegido sem licença ou autorização comprovada.

## Sucesso da primeira fatia vertical
Um jogador consegue criar um personagem de uma das classes, entrar em uma área pequena, controlar o mesmo personagem em uma perspectiva validada, mover-se e interagir, enfrentar uma ameaça, usar a mecânica característica da classe, salvar e retomar o progresso. O caminho para a segunda câmera e para o multiplayer deve estar demonstrado sem permitir que o cliente seja autoridade sobre resultados críticos.

## Estado de produção
Esta visão e os documentos narrativos/visuais são especificações de produto; o protótipo técnico inicial de duas câmeras e movimento está versionado na Godot Engine 4.8. A engine oficial é Godot 4.8, conforme ADR-0001. Ainda não existe uma fatia vertical completa nem build de produção homologada.