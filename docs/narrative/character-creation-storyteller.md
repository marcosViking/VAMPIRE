# Criação detalhada de personagem — ficha no formato Storyteller

**Estado:** especificação funcional inicial para PR 01.  
**Formato:** ficha de personagem estruturada em grupos de atributos, habilidades, vantagens, antecedentes e elementos próprios da classe, inspirada na organização de fichas Storyteller.  
**Importante:** esta especificação não reproduz a arte, o texto, o layout ou uma ficha oficial publicada. A interface final será original e a matemática será definida por uma edição/ruleset aprovado.

## 1. Objetivo

A criação deve permitir montar um personagem detalhado, reconhecível dentro do universo, pronto para jogar nas duas perspectivas de câmera. A ficha é a fonte organizada de identidade, capacidades, história e progressão do personagem.

A criação não será apenas um seletor de classe e aparência. O jogador deverá construir um conceito completo, com escolhas mecânicas e narrativas rastreáveis.

## 2. Fluxo de criação

O assistente de criação deve ser dividido em etapas, permitir voltar sem perder dados e mostrar pendências antes da confirmação.

1. **Conceito:** nome, conceito central, história curta, motivação, objetivo e estilo de interpretação.
2. **Classe:** Humano, Vampiro ou Lobisomem. A escolha determina os grupos de campos disponíveis.
3. **Origem e vínculos:** origem social, local, organização e relações. Vampiros recebem os campos de clã/linhagem; Lobisomens recebem os campos espirituais e de grupo que a edição suportar; Humanos recebem vínculos humanos.
4. **Identidade e personalidade:** arquétipo, natureza, comportamento, valores, convicções ou campos equivalentes, quando habilitados pela edição.
5. **Atributos:** distribuição nos grupos Físicos, Sociais e Mentais.
6. **Habilidades:** distribuição entre Talentos, Perícias e Conhecimentos, respeitando o catálogo e a edição.
7. **Vantagens e antecedentes:** antecedentes, qualidades, vantagens, méritos e defeitos disponíveis para a classe e o ruleset.
8. **Capacidades da classe:** armas/equipamentos para Humanos; Disciplinas e recursos de Sangue para Vampiros; dons, poderes espirituais, transformação e recursos próprios para Lobisomens.
9. **Aparência:** corpo-base, rosto, cabelo, pele, voz, roupas, acessórios e identidade visual de clã/grupo quando aplicável.
10. **História e revisão:** biografia, relações, eventos marcantes, objetivos, escolhas pendentes e resumo final da ficha.
11. **Confirmação:** validar orçamento de pontos, pré-requisitos, campos obrigatórios e coerência de classe; persistir versão inicial.

A ordem poderá mudar por UX, mas as dependências e validações permanecem.

## 3. Estrutura da ficha

| Grupo | Campos / conteúdo | Aplicação |
|---|---|---|
| Identificação | ID, nome, conceito, classe, status, versão da ficha | Todas as classes |
| História | origem, biografia, motivação, objetivo, eventos marcantes | Todas |
| Personalidade | natureza, comportamento, arquétipos e valores configuráveis | Conforme edição |
| Atributos | Físicos, Sociais e Mentais | Todas |
| Habilidades | Talentos, Perícias e Conhecimentos | Conforme catálogo |
| Antecedentes | contatos, recursos, influência, mentores, aliados ou equivalentes | Conforme classe e edição |
| Vantagens/defeitos | escolhas graduadas e pré-requisitos | Conforme classe e edição |
| Aparência | corpo, rosto, cabelo, pele, roupas e acessórios | Todas |
| Equipamento | armas, armaduras, ferramentas, itens e inventário | Conforme classe |
| Recursos derivados | vida, vontade, recursos especiais, resistências e outros derivados | Conforme ruleset |
| Poderes | Disciplinas, dons, poderes e transformações | Vampiros/Lobisomens |
| Relações | sire, progenitor, alcateia, facção, aliados, rivais e vínculos | Conforme classe |
| Progressão | experiência, melhorias, histórico e custos | Todas |

### Atributos

Manter três grupos de leitura tradicionais:

- **Físicos:** capacidades corporais relevantes para movimento, resistência e ações físicas.
- **Sociais:** interação, presença, persuasão e influência.
- **Mentais:** percepção, raciocínio, conhecimento e autocontrole cognitivo.

Os nomes específicos, a quantidade de atributos, os níveis e as regras de alocação devem vir da edição/ruleset selecionado. A interface deve aceitar uma quantidade variável de atributos sem exigir alteração de código.

### Habilidades

Organizar em três famílias configuráveis:

- **Talentos:** aptidões aprendidas e respostas práticas.
- **Perícias:** técnicas, treinamento e execução.
- **Conhecimentos:** estudo, investigação e saber especializado.

Os elementos concretos vêm do catálogo licenciado/aprovado. Não copiar descrições extensas de livros; armazenar identificador, nome autorizado, fonte, edição e descrição original ou licenciada.

### Antecedentes, vantagens e defeitos

A ficha deve permitir:
- Escolhas com níveis quando o ruleset assim definir.
- Pré-requisitos e incompatibilidades.
- Limites por classe, origem ou edição.
- Texto de justificativa/narrativa quando exigido.
- Histórico de aquisição e alteração.

O sistema não deve presumir que toda qualidade ou antecedente é aplicável a todas as classes.

## 4. Seções específicas por classe

### Humano

**Combate e capacidade:** armas e equipamentos.

A ficha Humana deve apresentar:
- Proficiência, treinamento ou aptidão com famílias de armas, quando definido.
- Armas de fogo e armas brancas disponíveis no catálogo aprovado.
- Equipamento de proteção, ferramentas, consumíveis e recursos.
- Especializações humanas, conhecimentos, contatos, investigação e preparação.
- Estado de munição e equipamentos no inventário, não como valores livres editados pelo cliente.

**Bloqueio:** nenhum Poder vampírico, Disciplina ou Dom de Lobisomem poderá ser selecionado para Humano. Se o universo/edição permitir exceções narrativas raras, elas exigem regra explícita, fonte e aprovação; não são padrão.

### Vampiro

**Combate e capacidade:** magia, Disciplinas e poderes vampíricos.

A ficha Vampírica deve apresentar, conforme a edição:
- Clã e eventual linhagem.
- Geração, sire/progenitor e relações de linhagem quando aplicáveis.
- Disciplinas e níveis/graduações.
- Recursos de Sangue: capacidade, saldo, custos, recuperação e histórico.
- Fome, alimentação, torpor, vulnerabilidades e condições especiais.
- Humanidade, caminho, convicções ou equivalente, apenas conforme a edição aprovada.
- Antecedentes e defeitos próprios.

O saldo de Sangue, os custos e os limites não podem ser informados como verdade pelo cliente. O servidor deve calculá-los a partir do ruleset e do estado autorizado.

### Lobisomem

**Combate e capacidade:** magia, dons, poderes espirituais e transformação.

A ficha de Lobisomem deve apresentar, conforme a edição:
- Tribo, auspício, raça/nascimento, alcateia e vínculos.
- Dons, rituais, habilidades espirituais e níveis.
- Formas e estados de transformação.
- Recursos próprios, resistência, regeneração e condições.
- Relações espirituais e elementos de história.
- Defeitos, antecedentes e restrições específicas.

Fúria, Gnose, Força de Vontade, formas, regeneração e outros nomes/valores são campos condicionais à edição e ao ruleset. Não fixar valores ou fórmulas por inferência.

## 5. Representação Storyteller na interface

- Atributos e habilidades podem ser apresentados em escala visual de pontos/pontos preenchidos, com rótulo textual e valor numérico acessível.
- O valor mecânico deve existir como dado tipado; não depender de uma imagem de bolinhas.
- Mostrar pontos disponíveis, gastos e restantes apenas quando o ruleset definir orçamento.
- Exibir pré-requisitos, incompatibilidades, origem e motivo de bloqueio junto ao campo.
- Oferecer resumo permanente da ficha durante a criação.
- Salvar rascunhos automaticamente e permitir retomada.
- Separar campos obrigatórios, opcionais, ocultos e exclusivos de classe.
- Permitir acessibilidade por teclado, leitor de tela, contraste e redução de movimento.

A ficha em jogo deve ter leitura rápida para ação 3D. A criação pode ser detalhada; o HUD não deve exibir a ficha inteira durante o combate.

## 6. Regras de dados e arquitetura

- A estrutura da ficha deve ser schema-driven e versionada por edição/ruleset.
- Cada campo deve declarar tipo, categoria, limite, origem, visibilidade, editabilidade, pré-requisitos e aplicabilidade por classe.
- Catálogos de Humanos, Vampiros e Lobisomens precisam de namespace e validação próprios.
- O servidor valida classe, origem, pré-requisitos, níveis, custos e alterações de ficha.
- O cliente não concede Poderes, Sangue, equipamento, experiência ou recursos por conta própria.
- Mudança de edição ou migração de ficha exige pré-validação, relatório de incompatibilidades e confirmação; nunca descartar campos silenciosamente.
- O mesmo personagem e ficha são usados pelas duas câmeras. Alternar perspectiva não cria personagem, ficha ou inventário duplicado.
- A persistência deve guardar versão do schema e identificador do ruleset aplicado à criação.

## 7. Critérios de aceite

- [ ] Criar um personagem de cada uma das três classes.
- [ ] Os formulários apresentam campos exclusivos sem misturar catálogos.
- [ ] Humano não recebe poderes sobrenaturais por seleção ou API.
- [ ] Vampiro só recebe Disciplinas do catálogo vampírico permitido.
- [ ] Lobisomem só recebe dons/poderes do catálogo próprio.
- [ ] Atributos, habilidades, vantagens e antecedentes respeitam o ruleset ativo.
- [ ] Orçamento de pontos e pré-requisitos são validados no servidor.
- [ ] Rascunho, retomada, edição e confirmação preservam escolhas.
- [ ] A ficha persiste sua versão e a edição/ruleset de origem.
- [ ] O resumo funciona nas duas perspectivas, sem duplicar estado.
- [ ] Campos derivados e recursos não podem ser forjados pelo cliente.
- [ ] A criação não reproduz arte, texto ou layout de ficha oficial sem licença.

## 8. Decisões ainda pendentes

1. Edição oficial de referência e regra de convivência com materiais de outras edições.
2. Lista definitiva de atributos, habilidades, antecedentes, vantagens e defeitos.
3. Orçamentos de pontos, níveis iniciais, fórmulas e custos.
4. Lista validada de clãs, linhagens, tribos, auspícios e demais escolhas.
5. Política de criação de personagem para single-player e multiplayer.
6. Quais campos aparecem no HUD e quais ficam somente na ficha completa.

Esses itens exigem fonte/decisão registrada. A estrutura da ficha pode avançar sem inventar valores.
