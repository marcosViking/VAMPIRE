# Universo e classes jogáveis

**Estado:** direção de produto aprovada; referência V5 e política de conteúdo original registradas na ADR-0002.  
**Limite:** a decisão editorial não representa licença, afiliação oficial ou autorização de uso de propriedade intelectual de terceiros.

## Identidade do jogo

VAMPIRE — DARK WORLD é um RPG de ação 3D de horror sobrenatural. V5 é a referência canônica interna para pesquisa e consistência do domínio Vampiro. A narrativa, personagens, diálogos, missões, localidades, organizações, regras de ação em tempo real e assets produzidos pelo projeto devem ser originais.

O jogo terá três classes jogáveis:

1. **Humanos:** combate baseado em armas, equipamentos, preparação e competências originais.
2. **Vampiros:** combate baseado em poderes sobrenaturais; V5 é a referência interna do domínio vampírico, com adaptação de gameplay própria.
3. **Lobisomens:** combate baseado em poderes e transformações de um sistema original do VAMPIRE; V5 não é fonte de regras de Lobisomens.

As classes são identidades de personagem e gameplay. Não são modos de câmera.

## Humano — arsenal, preparação e recursos

**Identidade de combate:** armas e equipamentos.

- Armas, proteção e equipamentos pertencem a catálogos originais e versionados do VAMPIRE.
- Atributos, habilidades, especializações e progressão humana serão especificados pelo sistema próprio.
- Preparação, posicionamento, investigação, sobrevivência e uso consciente de recursos compõem sua identidade.
- Nenhum catálogo sobrenatural pode ser concedido à classe Humano por seleção de interface ou requisição do cliente.
- Acesso a itens depende de regras autoritativas de personagem, inventário e mundo.

A classe Humano terá progressão própria.

## Vampiro — poderes, sangue e identidade

**Identidade de combate:** capacidades sobrenaturais vampíricas, com V5 como baseline interna de pesquisa.

- V5 é a única edição usada para orientar a consistência editorial do domínio Vampiro nesta PR.
- A adaptação para ação em tempo real terá especificação, dados, balanceamento e implementação próprios.
- Conceitos como clã, Disciplinas, Fome, Sangue e linhagem só entram no catálogo final após verificação de fonte, adequação de design e avaliação de direitos.
- Nenhum texto, tabela, lista extensa, ficha, arte, símbolo ou layout de material oficial será copiado.
- Valores, progressão, custos e efeitos não serão inventados nem atribuídos à edição sem fonte verificada.

A identidade visual, caso esses elementos sejam mantidos após revisão de direitos, deve ser criada originalmente e não copiar brasões, símbolos, roupas ou composições oficiais.

## Lobisomem — sistema original do VAMPIRE

**Identidade de combate:** poderes sobrenaturais e transformação, definidos pelo sistema original do projeto.

- A classe terá catálogo, recursos, transformação, progressão e regras próprios.
- Não importar automaticamente regras, termos, tribos, auspícios, formas, dons, rituais, personagens ou lore de Werewolf: The Apocalypse ou de outra linha.
- Qualquer futura aproximação com outra linha editorial exige decisão específica, registro de fonte e avaliação de direitos.
- A transformação altera apresentação, animação, locomoção e leitura de combate sem criar um personagem persistente separado.
- A aparência deve permitir individualidade.

## As câmeras não definem a classe

O mesmo personagem, progresso, missão, inventário, estado e mundo poderão ser apresentados em duas perspectivas:

- Câmera isométrica/aérea, com leitura ampla do cenário.
- Primeira pessoa, com ponto de vista do personagem.

A alternância entre perspectivas deverá preservar o estado do personagem e do mundo. A perspectiva não altera a classe nem a identidade de combate. A viabilidade e os limites de cada câmera são homologados na PR 02.

## Regras de compatibilidade e integridade

- Um único personagem possui um único conjunto de atributos, ficha, progressão e estado persistente.
- Catálogos de Humanos, Vampiros e Lobisomens têm namespaces e validações separados.
- V5 é fonte de referência apenas para o domínio Vampiro; não é fonte normativa para as demais classes.
- Revised não participa do cânone operacional desta PR.
- Não transportar automaticamente matemática, economia de ações ou regras de mesa do MestreRPG para o combate em tempo real.
- O servidor valida classe, recursos, poderes, inventário, progressão e resultados que afetem outros jogadores ou estado persistente.
- Conteúdo e regras originais precisam de IDs, versão, proveniência e testes.

## Decisão de edição e política de conteúdo

A direção aprovou V5 como referência canônica interna para o domínio Vampiro e determinou conteúdo original para o produto. Os limites de uso e os gates de direitos estão documentados em ADR-0002 e na governança de fontes.

- Não misturar V5 e Revised.
- Não apresentar Humanos ou Lobisomens como implementações oficiais de regras V5.
- Não importar regras de outras linhas para Lobisomens sem decisão própria.
- Não reproduzir materiais protegidos; nomes, marcas e elementos identificadores permanecem sujeitos à avaliação de direitos.
- Não declarar licença, autorização ou compatibilidade oficial sem evidência.

## Rastreabilidade das referências MestreRPG

As PRs do MestreRPG listadas na matriz de adaptação são referências de engenharia e organização. Não são fontes de cânone V5 nem autorizam cópia de código, textos, dados, assets ou runtime.
