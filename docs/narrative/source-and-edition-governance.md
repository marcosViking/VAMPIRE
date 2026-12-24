# Governança de edição, fontes e conteúdo original

**Estado:** decisão editorial registrada; avaliação de direitos de terceiros ainda pendente.  
**Decisão vinculante:** ADR-0002 — Referência V5 e política de conteúdo original.  
**Responsável pela decisão:** Direção do Projeto VAMPIRE.  
**Aplicação:** PR 01 — Narrativa e Conteúdo; obrigatória para narrativa, regras, fichas, catálogos, interface e assets.

## 1. Decisão aprovada

**Edição de referência: V5.**

Em 2026-12-24, a direção definiu:

- **V5 é a referência canônica interna para o domínio Vampiro.**
- **Todo conteúdo criado para VAMPIRE deve ser original.**
- **Revised não é edição operacional nem fonte concorrente.**
- **Humanos e Lobisomens usam conteúdo e regras originais do VAMPIRE.** V5 não é fonte de regras para Lobisomens.
- A ficha pode usar organização funcional inspirada no formato Storyteller, mas interface, textos, layout, arte e implementação serão próprios.

A escolha de V5 é editorial, não licença ou autorização. O produto não deve se apresentar como oficial, licenciado, aprovado ou afiliado a titulares sem comprovação.

## 2. Escopo de V5 e separação das classes

| Domínio | Fonte | Política |
|---|---|---|
| Vampiros | V5 | Referência canônica interna para pesquisa e consistência; adaptação de ação em tempo real original. |
| Humanos | VAMPIRE original | Regras, progressão, equipamento, história e catálogos próprios. |
| Lobisomens | VAMPIRE original | Regras, poderes, transformação, história e catálogos próprios; não importar Werewolf: The Apocalypse sem decisão separada e direitos avaliados. |
| Interface/ficha | VAMPIRE original | Não reproduzir ficha oficial, textos, layout ou elementos gráficos publicados. |
| Narrativa geral | VAMPIRE original | Personagens, diálogos, missões, locais, organizações e textos criados pelo projeto. |

Não misturar V5 com Revised. Adoção futura de outra edição exige nova ADR, rastreabilidade e análise de impacto.

## 3. Registro obrigatório por fonte

Toda fonte que influenciar uma decisão de produto deve registrar:

| Campo | Descrição |
|---|---|
| Identificador | ID estável da referência. |
| Título e edição | Título completo e edição/versão. |
| Editora/autoria | Titular/editor responsável, quando conhecido. |
| Publicação | Ano/versão e errata aplicável, quando verificadas. |
| Localizador | Página, capítulo, seção ou identificador verificável. |
| Localização | URL ou caminho do arquivo de referência autorizado. |
| Uso pretendido | Pesquisa, verificação, requisito, adaptação abstrata ou conteúdo autorizado. |
| Direitos | Licença, contrato, autorização ou “não verificado”. |
| Revisor | Responsável por validar referência e proveniência. |
| Estado | Estado definido na seção seguinte. |
| Decisão | Efeito sobre o VAMPIRE; “nenhuma” quando for apenas pesquisa. |

Não inventar página, errata, autorização ou titularidade. Registrar “não verificado” quando faltar evidência.

## 4. Estados permitidos

- **research-only:** consulta para pesquisa; não autoriza reprodução nem implementação de conteúdo protegido.
- **pending-rights:** há intenção de uso, mas licença, autorização ou escopo não foram comprovados.
- **approved-reference:** referência aprovada pela direção como baseline de pesquisa; não autoriza copiar conteúdo.
- **approved-for-use:** autorização/licença verificada para uso específico e aplicação aprovada; registrar escopo e limitações.
- **blocked:** fonte ou uso não pode ser incorporado até resolução documentada.

Aprovação editorial e autorização jurídica são verificações diferentes.

## 5. Registro inicial de referências

| Referência | Papel | Estado e limite |
|---|---|---|
| Vampiro: A Máscara V5 — fonte primária a identificar no registro | Baseline canônica interna do domínio Vampiro | approved-reference para pesquisa; não é licença de reprodução. Inventariar edição, errata e localizadores consultados. |
| V5 Storyteller's Toolkit | Apoio de pesquisa, quando consultado | research-only; não substitui fonte primária nem autoriza reprodução. |
| Storyteller's Companion (Revised) | Comparação histórica/estrutural | research-only; não integra o cânone operacional nem fornece regras ao catálogo V5. |
| MestreRPG — repositório e PRs na matriz de adaptação | Referência de arquitetura e organização | research-only; não copiar código, runtime, dados, textos, assets ou conteúdo privado. |

A lista não afirma que todos os materiais foram obtidos, licenciados ou verificados integralmente. A fonte primária concreta e seus localizadores devem ser registrados antes de atribuir números ou regras a V5.

## 6. Política de conteúdo original

O conteúdo entregue pelo VAMPIRE deve ser criado pelo projeto, incluindo:

- enredo, arcos, missões, diálogos, descrições e textos de interface;
- personagens, NPCs, organizações, locais e eventos próprios;
- regras de ação em tempo real, fórmulas, progressão, balanceamento e catálogos próprios;
- interface da ficha, HUD, ícones, símbolos, artes, modelos, animações, áudio e efeitos;
- código, schemas, documentação e dados de teste.

É proibido copiar ou adaptar por paráfrase próxima texto, tabelas, listas extensas, fichas oficiais, arte, capas, logos, brasões, diagramas, layouts ou outros materiais publicados. Reescrever palavras não comprova originalidade nem autorização de uma obra derivada.

Termos, marcas, clãs, personagens, lugares, símbolos e elementos identificadores associados ao universo V5 não devem ser presumidos como livres para distribuição. Seu emprego no produto final exige avaliação de direitos e, quando necessário, autorização documentada. Até essa validação, servem apenas como referência interna e não como alegação de produto oficial.

A decisão “conteúdo original” não elimina automaticamente questões de marca, cenário protegido, obra derivada ou licenciamento. Esta política não é parecer jurídico.

## 7. Regras de adaptação e engenharia

1. Separar referência editorial, interpretação, requisito, regra de domínio original e conteúdo final.
2. Manter rastreabilidade de V5 para decisões do domínio Vampiro, sem transcrever a fonte.
3. Não importar conceitos de Revised para o catálogo operacional V5.
4. Não tratar V5 como fonte de regras de Lobisomens ou Humanos.
5. Traduzir requisitos para ação em tempo real por especificação original, com testes e validação de balanceamento.
6. Não preencher números, custos, fórmulas, listas ou pré-requisitos por inferência.
7. Cada item original recebe ID, proveniência “VAMPIRE original”, versão e revisão narrativa.
8. O runtime consome catálogos versionados; o cliente não concede poderes, recursos ou progressão.
9. Não declarar compatibilidade oficial ou parceria sem autorização verificável.

## 8. Gates de conteúdo e publicação

Decisões concluídas:
- [x] Edição canônica interna definida: V5 para o domínio Vampiro.
- [x] Política de conteúdo original definida.
- [x] Separação editorial entre Vampiros V5 e Humanos/Lobisomens originais.

Permanecem pendentes antes de implementação/publicação de conteúdo dependente de terceiros:
- [ ] Inventariar a fonte primária V5 efetivamente consultada, versão/errata e localizadores.
- [ ] Revisar direitos de marcas, cenário e elementos identificadores antes de qualquer distribuição.
- [ ] Homologar a bíblia narrativa original, classes, ficha e catálogos próprios.
- [ ] Revisão técnica/narrativa independente no HEAD final.

A equipe pode avançar com material original, schemas, protótipos e testes sintéticos. Itens dependentes de propriedade intelectual de terceiros permanecem bloqueados até avaliação qualificada e evidência.

## 9. Manutenção

Toda nova fonte, licença, mudança de escopo ou contribuição narrativa deve atualizar este documento, a matriz de adaptação e a ADR correspondente na mesma PR.
