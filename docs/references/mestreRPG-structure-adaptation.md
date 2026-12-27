# Adaptação de referências do MestreRPG para VAMPIRE

## Princípio
O repositório mestredsl-eng/mestreRPG foi consultado como referência de regras estruturadas, organização de domínio, catálogos, testes, privacidade e governança. VAMPIRE é um produto independente, com runtime, conteúdo, dados e ciclo de releases próprios.

Nenhum código, runtime, banco, dados de campanha, assets ou texto de livro do MestreRPG é incorporado ao VAMPIRE. Cada ideia deve ser reavaliada para um RPG de ação 3D em tempo real.

## Matriz de adaptação

| Referência MestreRPG | Estado consultado | Aprendizado aproveitável | Adaptação prevista no VAMPIRE |
|---|---|---|---|
| [PR #556 — poderes por natureza](https://github.com/mestredsl-eng/mestreRPG/pull/556) | Integrada | Separação de catálogos e validação de poderes conforme a espécie; lacunas de fonte devem ser explícitas. | Humanos sem catálogo sobrenatural por padrão; catálogo de Disciplinas de Vampiros separado do catálogo de dons/poderes de Lobisomens. |
| [PR #260 — release de Sangue/D10](https://github.com/mestredsl-eng/mestreRPG/pull/260) | Integrada | Ledger, custo de ativação, idempotência, recuperação e capacidade de recurso. | Recurso vampírico autoritativo, ativação de Disciplina e custos configurados; sem rolagem de mesa como loop principal. |
| [PR #275 — Sangue na ficha](https://github.com/mestredsl-eng/mestreRPG/pull/275) | Integrada | Informação de recurso no contexto da ficha, sem painel duplicado e sem segundo seletor. | Integrar recursos específicos no local coerente da ficha Storyteller e HUD contextual. |
| [PR #279 — uso narrativo de Poder](https://github.com/mestredsl-eng/mestreRPG/pull/279) | Integrada | Distinguir poderes com resolução mecânica e ações narrativas. | Poderes podem ter efeitos de ação, exploração ou interação; todos os resultados críticos validados pelo domínio do jogo. |
| [PR #531 — cadeia de combate D10](https://github.com/mestredsl-eng/mestreRPG/pull/531) | Integrada | Separação de arma, atributos, habilidade, defesa, proteção, economia e consumo de munição. | Reorganizar em combate de ação em tempo real; não copiar turnos ou cadeia D10 diretamente. |
| [PR #534 — munição de prata](https://github.com/mestredsl-eng/mestreRPG/pull/534) | Integrada | Vulnerabilidades e exceções precisam de catálogo e identidade canônica, não texto livre do cliente. | Resistências e vulnerabilidades por classe serão definidas pelo ruleset e balanceadas para ação 3D. |
| [PR #538 — regeneração de Lobisomem](https://github.com/mestredsl-eng/mestreRPG/pull/538) | Integrada | Regeneração depende do estado de vida, tempo e limites; não deve ressuscitar indevidamente. | Adaptar regeneração a tempo de jogo, combate, cooldowns e recursos, após validação de edição. |
| [PR #565 — regras de Lobisomem](https://github.com/mestredsl-eng/mestreRPG/pull/565) | Integrada | Regras exclusivas por classe e bloqueio de transformação indevida de espécie. | Catálogo, estados, transformação e progressão exclusivos de Lobisomens. |
| [PR #557 — geração e caixão](https://github.com/mestredsl-eng/mestreRPG/pull/557) | Integrada | Linhagem, progenitor, geração, item pessoal e ciclo de morte/torpor precisam de vínculo persistente consistente. | Relações de linhagem vampírica e vulnerabilidade/torpor como dados de domínio, sujeitos a regras licenciadas. |
| [PR #607 — facções ocultas](https://github.com/mestredsl-eng/mestreRPG/pull/607) | Integrada | Filiação, autoridade, conhecimento e evidência são conceitos separados; acesso deve ser por observador. | Clãs, alcateias, sociedades humanas e organizações ocultas com segredos compartimentados por conhecimento do personagem. |
| [PR #600 — mapa da cena](https://github.com/mestredsl-eng/mestreRPG/pull/600) | Integrada | Projeção de mundo filtrada por personagem/percepção e sem vazamento de informações privadas. | Percepção e informação do mundo adaptadas à câmera, classe e conhecimento do personagem; sem copiar interface VTT. |
| [PR #633 — identidade visual dos clãs](https://github.com/mestredsl-eng/mestreRPG/pull/633) | Aberta, sem integração confirmada na consulta | Identidade de clã como camada de cor, silhueta, materiais e ornamentos, sem uniforme obrigatório. | Referência editorial para PR 02; produzir linguagem visual e assets originais, sem copiar artes, brasões ou composições. |
| [PR #636 — IA Mestra Narrativa](https://github.com/mestredsl-eng/mestreRPG/pull/636) | Aberta, Draft | Continuidade, memória narrativa, isolamento de conhecimento e distinção entre proposta narrativa e resultado mecânico. | Futuro subsistema narrativo próprio, subordinado às regras e ao estado autoritativo do jogo; não depende do runtime MestreRPG. |
| [PR #642 — ciclo de efeitos](https://github.com/mestredsl-eng/mestreRPG/pull/642) | Aberta, Draft | Efeitos precisam de magnitude, duração, acumulação, expiração e origem verificáveis. | Contrato de efeitos para magia, buffs, debuffs e condições, com valores e balanceamento específicos do VAMPIRE. |

**Nota de status:** os estados acima refletem a consulta realizada em 23/12/2026. PR aberta/Draft não é considerada funcionalidade entregue na branch principal.

## O que não será copiado

- Código de cliente, API, Socket.IO, banco ou runtime.
- Interface de mesa virtual ou resolução por turnos como loop principal.
- Dados de campanhas, fichas, jogadores, backups ou arquivos privados.
- Texto integral de livros, ilustrações, logotipos, símbolos, brasões, capas e layouts protegidos.
- Valores ou fórmulas sem fonte validada e decisão de adaptação.

## Método obrigatório de adaptação

1. Identificar PR, arquivo, regra e estado de integração no repositório de referência.
2. Registrar edição/fonte e distinguir regra publicada de proposta de implementação.
3. Classificar a ideia como conteúdo narrativo, regra de domínio, UX, arquitetura ou teste.
4. Definir equivalência no jogo de ação em tempo real.
5. Registrar o que muda, o que não será usado e quais lacunas dependem de decisão.
6. Implementar no código próprio do VAMPIRE, com testes independentes.

## Direitos e licenciamento

O uso das marcas e do universo oficial depende de autorização/licença apropriada. A pesquisa e a documentação não concedem direitos de reprodução. Até a confirmação documental, não incorporar conteúdo protegido; desenvolver somente especificações, materiais autorais e placeholders compatíveis com a política de licenças.