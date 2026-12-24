# Universo e classes jogáveis

**Estado:** direção de produto aprovada; cânone detalhado e edição de referência ainda precisam ser formalizados.

## Identidade do jogo

VAMPIRE — DARK WORLD é um RPG de ação 3D de horror sobrenatural baseado no universo de **Vampiro: A Máscara / Mundo das Trevas**. O jogador cria e desenvolve um personagem, explora um mundo reativo e participa de conflitos entre forças humanas e sobrenaturais.

O jogo terá três classes jogáveis:

1. **Humanos:** combate baseado em armas e equipamentos.
2. **Vampiros:** combate baseado em magia, Disciplinas e poderes vampíricos.
3. **Lobisomens:** combate baseado em magia, poderes sobrenaturais, dons espirituais e transformações.

As classes são identidades de personagem e gameplay. Não são modos de câmera.

## Humano — arsenal, preparação e recursos

**Identidade de combate:** armas e equipamentos.

- Armas de fogo, armas brancas e equipamentos de apoio, conforme catálogo autorizado.
- Atributos, talentos, habilidades e conhecimentos aplicáveis à ação em tempo real.
- Preparação, posicionamento, investigação, sobrevivência e uso consciente de recursos.
- Nenhum catálogo de Disciplinas vampíricas ou dons de Lobisomem pode ser concedido à classe Humano.
- Acesso a equipamentos e armas deve depender de regras de personagem, inventário e disponibilidade do mundo, não de permissões arbitrárias da interface.

A classe Humano não será uma classe sem progressão: sua evolução deve vir de competências, especializações, equipamento, relações, conhecimento e escolhas narrativas aprovadas.

## Vampiro — Disciplinas, sangue e linhagem

**Identidade de combate:** magia e capacidades sobrenaturais vampíricas.

- Disciplinas e poderes são selecionados de um catálogo específico de Vampiros e da edição/ruleset aprovado.
- O Sangue é um recurso central de ativação e sustentação, com capacidade, custo, recuperação e consequências definidos pelo ruleset.
- Clã, geração, linhagem e sire/progenitor devem ser registrados quando aplicáveis à edição escolhida.
- Alimentação, fome, torpor, vulnerabilidades e morte definitiva são dimensões próprias do ciclo vampírico.
- O visual do clã orienta paleta, silhueta, materiais e ornamentos, mas não deve funcionar como uniforme obrigatório.

A interface pode agrupar Disciplinas e outros efeitos sob a categoria de poderes sobrenaturais, mantendo os nomes e distinções do universo quando a edição de referência os exigir.

## Lobisomem — magia, dons e transformação

**Identidade de combate:** magia e poderes sobrenaturais próprios dos Lobisomens.

- Dons, rituais, capacidades espirituais e transformações devem vir de catálogo próprio e de fonte/edição validada.
- A transformação precisa alterar visual, animações, locomoção, alcance e leitura de combate sem trocar a identidade persistente do personagem.
- Regeneração, resistência, recursos espirituais e estados especiais precisam ser definidos pelo ruleset aprovado.
- Tribo, auspício, raça/nascimento, alcateia e vínculos espirituais só devem existir quando sustentados pela edição escolhida.
- O catálogo de Lobisomens é independente do catálogo de Disciplinas vampíricas.

A aparência e a transformação não devem reduzir todos os Lobisomens a um único modelo corporal; anatomia, proporções e detalhes devem admitir individualidade.

## As câmeras não definem a classe

O mesmo personagem, progresso, missão, inventário, estado e mundo poderão ser apresentados em duas perspectivas planejadas:

- Câmera isométrica/aérea, inspirada na leitura de jogo de Diablo II.
- Primeira pessoa, inspirada no enquadramento e ponto de vista de Counter-Strike.

A referência a Counter-Strike significa somente perspectiva/câmera. **VAMPIRE não passa a ser um jogo de tiro por causa dessa referência.** A classe Humano usa armas; Vampiros e Lobisomens usam magia e poderes sobrenaturais. A perspectiva não altera essa decisão.

A alternância entre perspectivas deverá preservar o estado do personagem e do mundo. A viabilidade de troca instantânea e suas limitações serão validadas na PR 02 e na arquitetura da PR 03.

## Regras de compatibilidade

- Um único personagem tem um único conjunto de atributos, progressão e estado persistente, independentemente da câmera.
- Regras e recursos exclusivos de uma classe não podem vazar para outra.
- Não adotar a classe Meta-humano do MestreRPG como quarta classe do VAMPIRE.
- Não transportar automaticamente a matemática de turnos, testes D10, imunidades ou economia de ações do MestreRPG para o combate em tempo real.
- Regras especiais como Sangue, Fúria, Gnose, Humanidade, Coragem, Vontade, geração, torpor, regeneração e resistências só entram após validar edição, fonte e adequação ao gameplay.

## Edição e cânone — bloqueio explícito

A edição principal de Vampiro: A Máscara ainda não foi selecionada. A política obrigatória de seleção, registro das fontes, compatibilidade entre edições e direitos de uso está em [Governança de edição, fontes e licenciamento](source-and-edition-governance.md).

Até essa decisão:
- Não fixar valores, pontos, custos, fórmulas ou listas de poderes.
- Não misturar termos e regras de V5, Revised ou outras edições sem ADR aprovada.
- Não declarar licença, autorização ou compatibilidade oficial sem evidência documental.
- Manter a ficha configurável e os catálogos pendentes claramente identificados.

## Rastreabilidade das referências MestreRPG

- PR #556: separação de catálogos de Poderes por natureza; a própria PR registra que nomes, níveis e custos exigem fonte oficial.
- PR #260, #275 e #279: referência de engenharia para Sangue e ativação de Poderes; os fluxos de mesa não serão copiados como gameplay.
- PR #557: referência de engenharia para geração, progenitor, caixão e torpor.
- PR #538 e #565: referência de engenharia para regeneração e regras específicas de Lobisomem.
- PR #531 e #534: referência de estrutura para armas, munição, defesa e resistência; regras de turno precisam ser redesenhadas.
- PR #607: referência para facções ocultas, filiação, conhecimento e informação compartimentada.
- PR #636: referência arquitetural para continuidade narrativa e IA; permanece Draft e não será tratada como implementação completa.

Essas PRs são fontes de pesquisa. Nenhum código, texto de livro, asset ou runtime do MestreRPG é incorporado ao VAMPIRE.
