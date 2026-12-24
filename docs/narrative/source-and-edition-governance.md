# Governança de edição, fontes e licenciamento

**Estado:** bloqueio editorial e de direitos aberto; não há edição canônica aprovada neste documento.  
**Aplicação:** PR 01 — Narrativa e Conteúdo; obrigatória para catálogos, regras, fichas e conteúdo narrativo que dependa de fontes externas.

## 1. Decisão atual

VAMPIRE — DARK WORLD usa o universo de **Vampiro: A Máscara / Mundo das Trevas como referência de produto**, mas a edição canônica ainda **não foi selecionada**. Esta lacuna é intencional e deve permanecer visível até que a direção aprove uma edição/fonte principal e a equipe confirme a base de direitos de uso.

Não inferir uma decisão a partir de materiais consultados isoladamente. Referências V5 e Revised não são intercambiáveis e não podem ser misturadas silenciosamente.

Até a aprovação:
- A ficha usa grupos genéricos configuráveis (atributos, habilidades, antecedentes, vantagens/defeitos, recursos e capacidades de classe).
- Valores, custos, fórmulas, níveis, limites e catálogos oficiais ficam sem implementação ou com placeholders claramente identificados.
- Regras autorais do VAMPIRE devem ser rotuladas como conteúdo original e nunca atribuídas ao cânone oficial.
- O produto não deve afirmar compatibilidade oficial, licença, parceria ou autorização que não esteja documentada.

## 2. Registro obrigatório por fonte

Toda fonte usada para influenciar conteúdo de produto deve ter um registro com:

| Campo | Obrigatoriedade | Descrição |
|---|---|---|
| Identificador | Obrigatório | ID estável da referência. |
| Título e edição | Obrigatório | Título completo e edição/versão, sem abreviação ambígua. |
| Editora/autoria | Obrigatório | Titular/editor responsável, quando conhecido. |
| Publicação | Obrigatório | Ano/versão e errata aplicável, se houver. |
| Localizador | Obrigatório | Página, capítulo, seção ou identificador verificável. |
| Localização | Obrigatório | URL ou caminho do arquivo de referência autorizado. |
| Uso pretendido | Obrigatório | Pesquisa, citação curta, requisito, adaptação abstrata ou conteúdo autorizado. |
| Direitos | Obrigatório | Licença, contrato, autorização ou “não verificado”. |
| Revisor | Obrigatório | Responsável por validar a referência e os direitos. |
| Estado | Obrigatório | Um dos estados definidos abaixo. |
| Decisão | Obrigatório | Como a fonte afeta o VAMPIRE; registrar “nenhuma” quando for apenas pesquisa. |

## 3. Estados permitidos

- **research-only:** referência consultada para entender contexto; não autoriza reprodução nem implementação de regra derivada.
- **pending-rights:** uso desejado, mas titularidade, licença ou autorização ainda não foram comprovadas.
- **approved-reference:** a direção aprovou a referência como fonte de pesquisa. Isso, isoladamente, não autoriza copiar seu conteúdo.
- **approved-for-use:** licença/autorização foi verificada para o uso específico e a direção aprovou a aplicação. Registrar escopo e limitações.
- **blocked:** fonte ou uso não pode ser incorporado até resolução documentada.

A aprovação editorial e a autorização jurídica são verificações diferentes. Um estado nunca substitui o outro.

## 4. Referências conhecidas nesta etapa

| Referência | Edição | Uso nesta PR | Estado |
|---|---|---|---|
| Vampiro: A Máscara — livros e materiais oficiais | Não definida | Pesquisa de universo; não importar texto, tabelas, fichas, artes ou regras numéricas | research-only / pending-rights |
| Storyteller’s Companion (Revised) | Revised | Referência comparativa de organização; não funde regras com outras edições | research-only / pending-rights |
| Renegade V5 Storyteller’s Toolkit | V5 | Referência comparativa; não estabelece V5 como edição canônica | research-only / pending-rights |
| MestreRPG — repositório e PRs identificadas em `mestreRPG-structure-adaptation.md` | Implementação própria | Pesquisa de arquitetura e organização; não copiar runtime, código, dados ou texto | research-only |

As referências acima não são evidência de licença para uso comercial ou distribuição. URLs de páginas de venda, visualização, compartilhamento ou armazenamento não equivalem a autorização do titular.

## 5. Regras de adaptação

1. Separar fatos do universo, regras publicadas, interpretação editorial, adaptação para ação em tempo real e criação original.
2. Registrar edição, versão e localizador em cada regra que pretenda reproduzir ou adaptar.
3. Não misturar V5, Revised ou outras edições sem ADR específica que explique compatibilidade, divergências e impacto na ficha.
4. Não copiar parágrafos, tabelas, listas extensas, fichas oficiais, artes, capas, brasões, símbolos ou layout publicado.
5. Nomes próprios, marcas, clãs e elementos do cenário continuam sujeitos à análise de direitos; não presumir que a referência pública concede uso.
6. Uma adaptação mecânica pode exigir autorização mesmo quando o texto for reescrito. Reescrita não prova liberdade de uso.
7. Todo conteúdo original deve receber identificador próprio, proveniência “VAMPIRE original” e revisão narrativa.
8. O runtime deve consumir catálogos versionados e aprovados; nunca preencher números ou fórmulas por inferência do cliente.

## 6. Responsável pela decisão

A decisão de edição de referência, escopo de compatibilidade e bloqueios de conteúdo deve ser registrada pela Direção do Projeto VAMPIRE. O registro deve identificar explicitamente o responsável pela decisão, a data, a edição aprovada, as fontes primárias e a evidência documental dos direitos de uso. A validação jurídica deve ser feita por pessoa qualificada; não é substituída por aprovação editorial.

## 7. Bloqueios de aceite da PR 01

A Bíblia pode avançar como especificação genérica, mas a homologação final de conteúdo dependente de edição fica bloqueada até registrar:

- [ ] Edição principal e versão/errata aplicáveis.
- [ ] Edições complementares permitidas e política de conflito entre elas.
- [ ] Fonte primária para atributos, habilidades, antecedentes e regras por classe.
- [ ] Fonte para Disciplinas vampíricas, dons/transformações de Lobisomens e recursos específicos.
- [ ] Avaliação de direitos/autorizações para o uso previsto no produto e sua distribuição.
- [ ] Aprovação editorial da matriz de adaptação e dos elementos originais.
- [ ] Decisão registrada pela direção do projeto com responsável e data.

## 8. Critério de desbloqueio

O bloqueio só pode ser removido quando a direção aprovar explicitamente a edição e a proveniência e quando a autorização para o uso pretendido estiver documentada. Até lá, a equipe pode validar estrutura da ficha, fluxo de criação, separação de classes, UX, schema e testes com dados sintéticos originais, mas não pode declarar o cânone, os catálogos numéricos ou a compatibilidade oficial concluídos.

## 9. Revisão

Qualquer nova fonte, material ou licença deve atualizar este documento e a matriz de adaptação na mesma PR que introduzir o conteúdo dependente dela. Revisar o registro a cada mudança de edição, política de direitos ou escopo de distribuição.
