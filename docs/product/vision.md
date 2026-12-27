# Visão do produto

## Identidade
- **Repositório:** VAMPIRE
- **Produto:** VAMPIRE — DARK WORLD
- **Referência editorial:** V5 como baseline canônica interna somente para o domínio Vampiro.
- **Política de conteúdo:** narrativa, personagens, diálogos, locais, missões, regras de ação em tempo real, interface e assets originais.
- **Classes jogáveis:** Humanos, Vampiros e Lobisomens; Humanos e Lobisomens usam sistemas originais do VAMPIRE.
- **Gênero:** RPG de ação e horror sobrenatural 3D.
- **Engine oficial:** Unreal Engine 5.9, conforme ADR-0001.
- **Protótipo legado:** Godot Engine 4.8, congelado em `game/` como referência temporária até a paridade Unreal.
- **Câmeras:** duas perspectivas para o mesmo personagem: isométrica/aérea e primeira pessoa.
- **Modos previstos:** single-player e multiplayer.
- **Mapas:** cinco regiões estruturam a campanha planejada: Cidade Velha de Santa Bruma (gótica), Distrito Neon de Vesper (metrópole moderna), Jardins de Cinza (residencial), Complexo Ferro-Negro (industrial) e Território do Véu (sobrenatural). A campanha greybox tem quinze missões em cinco capítulos.

A decisão editorial V5/conteúdo original não representa licença, parceria ou afiliação oficial. Direitos de marcas, cenário e elementos identificadores de terceiros devem ser avaliados antes da distribuição.

## Experiência central
Criar um personagem detalhado em uma ficha original organizada no formato Storyteller, escolher uma das três classes, explorar um mundo sombrio, desenvolver capacidades próprias, enfrentar ameaças em tempo real e participar de conflitos entre forças humanas e sobrenaturais.

## Classes e identidade de combate
- **Humanos:** utilizam armas, equipamentos e competências de um sistema original.
- **Vampiros:** utilizam capacidades sobrenaturais; V5 orienta internamente a consistência editorial do domínio Vampiro, mas as regras de ação em tempo real e a implementação são originais.
- **Lobisomens:** utilizam poderes e transformações de um sistema original do VAMPIRE; V5 não é fonte de suas regras.
- As classes não são modos de câmera. A perspectiva não altera a identidade de combate.

## Duas perspectivas, um único jogo
1. **Isométrica/aérea:** leitura ampla do cenário, personagem e inimigos, exploração e combate com visão tática.
2. **Primeira pessoa:** ponto de vista do personagem, exploração próxima e interação imersiva.

As duas câmeras devem compartilhar personagem, atributos, ficha, inventário, recursos, missões, progressão e mundo persistente. A alternância foi validada no protótipo Godot legado (PRs 02/04); a implementação Unreal precisa passar pela compilação e pelos testes de runtime definidos na ADR-0001 e no plano de migração.

## Pilares
1. Identidade de classe clara.
2. Ação legível e responsiva em tempo real.
3. Criação detalhada e interface original de personagem.
4. Mundo reativo, com conteúdo narrativo produzido pelo projeto.
5. Multiplayer íntegro, com autoridade do servidor.
6. Produção sustentável, validando uma fatia vertical antes de multiplicar mapas, inimigos, poderes e assets.

## Limites de propriedade intelectual

V5 é baseline de pesquisa e consistência somente para o domínio Vampiro; a escolha não constitui licença ou afiliação oficial. Não reproduzir textos, tabelas, fichas, artes, marcas, símbolos ou layouts. Humanos e Lobisomens terão sistemas próprios. A política completa está em ADR-0002 e na governança narrativa. Elementos de terceiros que dependam de autorização não podem ser distribuídos até que o uso esteja documentado ou sejam substituídos por material próprio.

## Fora do escopo inicial
- Reproduzir uma mesa de RPG, VTT ou resolução por turnos como loop principal.
- Transformar a primeira pessoa em compromisso com gênero shooter.
- Importar o runtime do MestreRPG.
- Construir cinco mapas completos antes de validar sistemas compartilhados.
- Importar regras de outra linha editorial para Lobisomens sem decisão e direitos avaliados.
- Reproduzir conteúdo protegido sem licença ou autorização comprovada.

## Sucesso da primeira fatia vertical
Um jogador consegue criar um personagem de uma das classes, entrar em uma área pequena, controlar o mesmo personagem em uma perspectiva validada, mover-se e interagir, enfrentar uma ameaça, usar uma mecânica característica da classe, salvar e retomar o progresso. A segunda câmera e o caminho para multiplayer são demonstrados sem permitir que o cliente seja autoridade sobre resultados críticos.

## Estado de produção
A visão e os documentos narrativos/visuais são especificações. O protótipo Godot 4.8 permanece congelado como referência. O bootstrap C++ do Unreal 5.9 está em migração e ainda não existe uma fatia vertical Unreal completa, compilada ou homologada.
