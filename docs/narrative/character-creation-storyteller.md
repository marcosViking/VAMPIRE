# Criação de personagem — ficha original em formato Storyteller

**Estado:** especificação funcional da PR 01.  
**Formato:** organização de ficha inspirada no formato Storyteller; interface, textos, layout, arte e implementação serão originais.  
**Baseline editorial:** V5 para o domínio Vampiro; regras próprias para Humanos e Lobisomens.  
**Importante:** não reproduzir ficha oficial, texto, arte, layout, tabela ou apresentação editorial publicada.

## 1. Objetivo

A criação deve produzir um personagem completo, com identidade, história, capacidades, vínculos e progressão rastreáveis, pronto para jogar nas duas perspectivas. A ficha é a representação persistente do personagem, não uma reprodução de ficha oficial.

## 2. Fluxo de criação

1. **Conceito:** nome, conceito, motivação, objetivo e resumo original da história.
2. **Classe:** Humano, Vampiro ou Lobisomem. A classe determina schema, campos e catálogos próprios.
3. **Origem e vínculos:** origem social, local, organizações e relações originais; campos vampíricos só quando confirmados pelo baseline V5 e pela política de direitos.
4. **Identidade e personalidade:** traços, convicções, comportamento e valores definidos pelo design original.
5. **Atributos:** agrupamento de leitura Físico, Social e Mental, com campos efetivamente definidos pelo ruleset ativo.
6. **Habilidades:** para Vampiros, organização interna alinhada ao baseline V5; para Humanos e Lobisomens, grupos e competências do sistema original do VAMPIRE.
7. **Antecedentes e vantagens:** escolhas originais e versionadas, com pré-requisitos e aplicabilidade por classe.
8. **Capacidades da classe:** arsenal/equipamento humano; poderes vampíricos adaptados; poderes e transformação de Lobisomem originais.
9. **Aparência:** corpo-base, rosto, cabelo, pele, voz, roupas, acessórios e identidade visual original.
10. **História e revisão:** biografia, relações, eventos marcantes, objetivos e pendências.
11. **Confirmação:** validar orçamento, pré-requisitos e campos obrigatórios do schema; persistir versão inicial.

## 3. Estrutura da ficha

| Grupo | Campos / conteúdo | Aplicação |
|---|---|---|
| Identificação | ID, nome, conceito, classe, status e versão | Todas as classes |
| História | origem, biografia, motivação, objetivo e eventos | Todas |
| Personalidade | traços, convicções e comportamento | Todas, conforme schema |
| Atributos | grupos Físico, Social e Mental | Todas; campos definidos por ruleset |
| Habilidades | competências e especializações por domínio | Todas; catálogos separados |
| Antecedentes | relações, contatos, recursos e vínculos originais | Conforme classe |
| Vantagens/defeitos | escolhas, limites e pré-requisitos próprios | Conforme classe |
| Aparência | corpo, rosto, cabelo, pele, roupas e acessórios | Todas |
| Equipamento | armas, proteção, ferramentas e inventário | Principalmente Humanos |
| Recursos derivados | vida, vontade e recursos próprios do sistema | Conforme ruleset original/adaptado |
| Poderes | capacidades sobrenaturais e transformações | Vampiros/Lobisomens, em catálogos separados |
| Relações | vínculos, aliados, rivais e organizações | Todas |
| Progressão | experiência, melhorias, histórico e custos | Todas |

### Atributos e habilidades

A camada de apresentação usa grupos Físico, Social e Mental. O schema declara campos concretos, tipos, limites e validação por classe e ruleset.

Para o domínio Vampiro, o modelo de habilidades será conferido contra a referência V5 autorizada. Não usar como baseline a divisão histórica de Talentos, Perícias e Conhecimentos de Revised. Não copiar listas completas ou descrições publicadas; nomes e dados destinados à distribuição exigem avaliação de direitos.

Humanos e Lobisomens terão competências, nomes, limites e progressão originais do VAMPIRE. Não herdar seus catálogos do modelo vampírico.

### Antecedentes, vantagens e defeitos

A ficha permite escolhas versionadas, pré-requisitos, incompatibilidades, limites por classe e justificativa narrativa original. O sistema não presume que todo item se aplica a todas as classes.

## 4. Seções específicas por classe

### Humano

- Proficiências e especializações do sistema original.
- Armas, proteção, ferramentas e consumíveis de catálogos próprios.
- Contatos, investigação, preparação e conhecimento.
- Inventário e munição validados no servidor.
- Nenhum poder vampírico ou de Lobisomem por seleção de interface ou chamada de API.

### Vampiro

- Schema guiado pelo baseline V5, sujeito à verificação da fonte primária.
- Campos de identidade vampírica e capacidades somente quando confirmados e pertinentes ao estágio do personagem.
- Poderes organizados em catálogo próprio de implementação, com proveniência e versão.
- Recursos, custos e efeitos de ação em tempo real definidos por especificação original do VAMPIRE; não inferir valores nem copiar progressão publicada.
- A interface não reproduz ficha, texto, arte, ícones, diagramas ou layout oficial.

### Lobisomem

- Ficha, progressão, capacidades, recursos, transformação e relações definidos por sistema original.
- Não importar catálogos, terminologia, personagens ou regras de Werewolf: The Apocalypse sem decisão e avaliação de direitos separadas.
- A transformação altera apresentação e capacidades, preservando a identidade persistente do personagem.

## 5. Representação na interface

- Apresentação visual própria, com valores tipados e acessíveis.
- Exibir orçamento, custos e pré-requisitos apenas quando definidos no ruleset ativo.
- Mostrar origem e motivo de bloqueio junto ao campo.
- Resumo permanente durante criação; ficha completa separada do HUD de combate.
- Rascunho, retomada e edição sem perda de dados.
- Acessibilidade por teclado, leitor de tela, contraste e redução de movimento.

## 6. Regras de dados e arquitetura

- Schema-driven e versionado por classe e ruleset.
- Cada campo declara tipo, categoria, limite, origem, visibilidade, editabilidade, pré-requisitos e aplicabilidade.
- Catálogos de Humanos, Vampiros e Lobisomens têm namespaces e validações próprios.
- O servidor valida classe, origem, pré-requisitos, custos, poderes e alterações de ficha.
- O cliente não concede recursos, equipamentos, experiência ou capacidades.
- Migração de schema gera relatório de incompatibilidades e nunca descarta campos silenciosamente.
- As duas câmeras usam a mesma ficha, personagem, inventário e progressão.
- Persistência registra versão do schema e identificador do ruleset.

## 7. Critérios de aceite

- [ ] Criar personagem de cada classe usando schemas próprios.
- [ ] Campos e catálogos não vazam entre classes.
- [ ] Humano não recebe capacidades sobrenaturais por cliente/API.
- [ ] Vampiro usa catálogo próprio alinhado à referência V5 aprovada.
- [ ] Lobisomem usa sistema original do VAMPIRE.
- [ ] Orçamentos, pré-requisitos e valores são validados no servidor.
- [ ] Rascunho, retomada, edição e confirmação preservam escolhas.
- [ ] A ficha registra versão e identificador de ruleset.
- [ ] O mesmo personagem é usado nas duas perspectivas.
- [ ] Recursos derivados não podem ser forjados pelo cliente.
- [ ] Interface, textos, arte e layout são originais.

## 8. Decisões tomadas e pendências

**Decisões tomadas:**
1. V5 é baseline canônica interna somente para o domínio Vampiro.
2. Humanos e Lobisomens usam sistemas originais.
3. Conteúdo e apresentação são originais; não copiar fichas ou materiais publicados.

**Pendências de implementação/homologação:**
1. Inventariar e validar a fonte V5 autorizada, edição/errata e localizadores.
2. Definir schemas e campos finais sem reproduzir listas protegidas.
3. Especificar valores, fórmulas, custos e balanceamento próprios do VAMPIRE.
4. Construir catálogos originais de Humanos e Lobisomens.
5. Homologar criação, persistência, migração e validação de servidor.
6. Concluir avaliação de direitos para elementos identificadores de terceiros antes de distribuir o produto.
