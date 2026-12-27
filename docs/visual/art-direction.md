# Direção de arte — VAMPIRE: DARK WORLD

## Objetivo visual

Construir um RPG de horror sobrenatural 3D com atmosfera gótica contemporânea, personagens expressivos e ambientes legíveis durante a ação. O visual deve transmitir decadência, poder, conflito social, perigo e mistério sem sacrificar leitura de combate, navegação ou interface.

Esta é uma direção inicial para prototipagem. Materiais, paleta final, densidade geométrica, fidelidade, iluminação e orçamento de desempenho serão avaliados na fatia vertical.

## Linguagem geral

- **Atmosfera:** gótica, sombria, urbana e sobrenatural, com variação regional por local, facção e história.
- **Materiais:** pedra envelhecida, concreto, metal oxidado, vidro, couro, tecidos, madeira e superfícies orgânicas.
- **Iluminação:** contraste entre fontes práticas, zonas de sombra e acentos sobrenaturais; preservar leitura do personagem e dos inimigos.
- **Cores de base sugeridas:** obsidiana, carvão, vinho profundo, vermelho escuro, ouro envelhecido e marfim.
- **Efeitos:** magia e poderes devem ter assinatura visual própria, tempo de leitura, intensidade ajustável e opções de acessibilidade.
- **Silhueta:** personagem e ameaça devem ser distinguíveis mesmo em visão isométrica e em cenários de baixa iluminação.

## Identidade das classes

### Humanos
- Silhuetas construídas por roupas, armaduras, equipamentos e postura.
- Armas e ferramentas devem ser legíveis no corpo e na animação.
- Aparência pode representar profissão, treinamento, recursos, origem e afiliação.
- Não usar brilho sobrenatural ou elementos mágicos como identidade visual padrão.

### Vampiros
- Aparência individual ligada a clã, linhagem, idade, status, estilo pessoal e história.
- Materiais, acessórios e detalhes podem sugerir aristocracia, marginalidade, ocultação, disciplina, beleza, decadência ou horror.
- Efeitos visuais de Disciplinas devem ter linguagem própria por família de poder, sem virar ruído constante.
- O estado vampírico pode aparecer em animação, olhar, postura e efeitos contextuais, não somente em olhos vermelhos genéricos.

### Lobisomens
- Corpo, roupas e acessórios devem funcionar com estados de transformação.
- A transformação deve preservar identidade individual, reconhecibilidade e continuidade das roupas/equipamentos conforme a regra do jogo.
- Efeitos espirituais e mágicos precisam de linguagem visual própria, diferente das Disciplinas vampíricas.
- Não reduzir todos os Lobisomens a um mesmo modelo ou apenas a uma criatura genérica.

## Protótipo legado e mudança de direção

O projeto Godot em `game/` contém silhuetas procedurais de Humano, Vampiro e Lobisomem. Foram úteis para testar escala, câmera e leitura básica, mas o resultado foi considerado visualmente insuficiente para a direção pretendida. Essa composição está congelada como referência técnica e não será tratada como arte final.

A produção visual oficial passa para Unreal Engine 5.9. A prioridade será criar assets artísticos reais, kit modular, materiais PBR, iluminação, composição e animações; não apenas substituir primitivas por outras primitivas.

## Personagem e avatar em camadas

A construção visual deverá separar:

1. corpo-base e anatomia;
2. aparência individual: rosto, cabelo, pele, proporções e detalhes;
3. roupas, armaduras e acessórios;
4. identidade de clã, tribo, facção ou organização;
5. estado sobrenatural e transformação;
6. ferimentos persistentes por região anatômica;
7. cicatrização, sujeira, desgaste e alterações temporárias.

Trocar roupa, acessório, tema visual ou perspectiva não apaga nem desloca ferimentos persistidos. Efeitos não devem alterar dados de personagem por inferência visual.

## Requisitos transversais

- Personalização individual acima de uniformes automáticos.
- Silhuetas reconhecíveis para cada classe e família de inimigos.
- Animações legíveis nas duas perspectivas.
- Separação entre modelo de corpo inteiro e assets de primeira pessoa (mãos/itens), ambos ligados à mesma identidade do personagem.
- LODs, culling, materiais e efeitos compatíveis com o orçamento de desempenho.
- Acessibilidade: contraste, redução de movimento, intensidade de flashes e opções para efeitos visuais.
- Nenhuma informação mecânica essencial pode depender somente de cor ou efeito.

## Propriedade intelectual

A direção visual toma referências de gênero e pesquisa editorial como estudo. Produzir arte, brasões, símbolos, padrões, fontes, roupas e composições originais. Não copiar capas, ilustrações internas, símbolos, logotipos, personagens, tipografia proprietária ou layouts de livros/jogos. A referência ao universo oficial não comprova licença de uso.

## Critérios de validação visual

- [ ] Um personagem das três classes reconhecível em isométrico.
- [ ] O mesmo personagem reconhecível em primeira pessoa.
- [ ] Personalização individual funciona sem uniforme obrigatório de clã.
- [ ] Identidade de clã legível sem depender somente da cor.
- [ ] Transformação de Lobisomem mantém continuidade de personagem.
- [ ] Poderes vampíricos e poderes de Lobisomens têm assinaturas visuais distintas.
- [ ] Ferimentos e estados persistentes não são apagados por troca de roupa/câmera.
- [ ] Efeitos não prejudicam leitura, acessibilidade ou desempenho.


## Visual Alpha 0.3.0 — primeira passagem implementada

A primeira região recebeu uma composição gótica procedural com catedral, torres, rosácea, portão ogival, casas medievais, lampiões âmbar, fonte, cemitério e piso molhado. O ambiente passou a usar céu noturno, lua, luz fria, névoa e gradação. Humano, Vampiro, Lobisomem e Sentinela receberam composição visual mais trabalhada; as três classes também têm mãos/equipamentos próprios na primeira pessoa.

Esta entrega melhora a composição e a identidade visual, mas ainda usa malhas procedurais em runtime. Não deve ser confundida com modelos de produção esculturados, rigs completos, animações esqueléticas, VFX finais ou arte final para todas as regiões. Os critérios de aprovação manual continuam em aberto. Consulte **docs/visual/VISUAL-PASS-0.3.0.md**.


## Pipeline de arte oficial — Unreal Engine 5.9

### Ambientes
- Kit modular gótico com escala e pivôs padronizados: paredes, arcos, pilares, cornijas, telhados, portas, janelas, fachadas e interiores.
- Modelos únicos de ponto focal para a catedral, portões, praças e landmarks de Santa Bruma.
- Materiais PBR com variações de pedra, concreto, madeira, ferro, tecido, vidro, couro e superfícies molhadas.
- Decals de desgaste, sujeira, rachaduras, sangue cenográfico e sinalização narrativa.
- Lumen para iluminação global/reflexos dinâmicos em plataformas compatíveis; iluminação assada/fallback quando necessário.
- Nanite para assets estáticos elegíveis; LODs e meshes convencionais para personagens/peças que não se adequem.
- PCG para variação de vegetação, detritos e props secundários, preservando composição manual dos pontos focais.

### Personagens
- Meshes esqueléticas com anatomia e silhueta de cada classe, não apenas troca de cor.
- Rigs e Animation Blueprints com estados de idle, locomotion, combate, reação, poderes e transformação.
- Sistema modular para roupa, armadura, acessórios, itens e identidade de clã/facção.
- Primeira pessoa com braços/itens de apresentação anexados à mesma entidade e inventário do personagem.
- Lobisomem com estados de transformação legíveis, preservando identidade, proporções e continuidade visual.

### VFX e pós-processamento
- Niagara para poderes, névoa localizada, partículas ambientais e efeitos de impacto.
- Iluminação prática e contraste controlado: fontes quentes de lampiões contra luz fria da noite.
- Pós-processamento com exposição estável, gradação coerente e bloom limitado.
- Opções para intensidade de flashes, redução de movimento e legibilidade.

### Critérios de imagem
- [ ] A imagem final não pode depender de cubos, cápsulas ou primitivas como personagem/arquitetura principal.
- [ ] O jogador deve reconhecer personagem, ameaça, caminho e objetivo em cada câmera.
- [ ] A Cidade Velha deve conter composição de primeiro plano, plano médio e fundo, com escala e profundidade legíveis.
- [ ] Materiais precisam mostrar resposta distinta à luz e escala correta de textura.
- [ ] Personagens devem ter rig, animação e roupa coerentes com o estado da classe.
- [ ] A imagem deve ser aprovada em captura do runtime Unreal, não apenas em screenshot do editor.
- [ ] Performance e qualidade visual devem ser avaliadas nos perfis gráficos definidos.

A configuração inicial do renderer está registrada no projeto Unreal, mas ainda não existe captura ou benchmark Unreal homologado. O pipeline não deve ser reportado como concluído antes da primeira execução real.
