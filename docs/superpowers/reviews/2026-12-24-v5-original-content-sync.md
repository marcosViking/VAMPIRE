# Registro de sincronização — baseline V5 e conteúdo original

**Data:** 2026-12-24  
**Repositório:** marcosViking/VAMPIRE  
**Escopo:** sincronização documental PR #1 → PR #2.

## Decisões da direção

- V5 é referência canônica interna somente para o domínio Vampiro.
- Todo conteúdo criado para VAMPIRE deve ser original.
- Humanos e Lobisomens usam regras e catálogos próprios.
- Revised não integra o cânone operacional.
- A decisão editorial não concede licença, autorização, parceria ou afiliação oficial.

## Atualização da PR #1

A decisão foi registrada em ADR-0002. A documentação de governança, universo/classes, ficha, README, visão e escopo da PR foi alinhada. Os testes exigem V5, conteúdo original e separação das classes.

A CI #65 falhou por uma expressão regular inválida no teste de governança. A expressão foi corrigida e a CI #66 passou no HEAD cf6b6457b215feab85edffaaf2f5afc221ea2d7d.

## Escopo da PR #2

A branch visual recebe a documentação aprovada da PR #1 e alinha sua visão, roadmap, documentos visuais e cliente Godot. A atualização não implementa regras de V5, não importa catálogos oficiais e não transforma os placeholders em assets finais.

O protótipo continua limitado a uma entidade lógica, duas câmeras, movimentação básica, silhuetas geométricas temporárias e smoke test ENet local. Não comprova gameplay completo, benchmark gráfico ou multiplayer de produção.

## Gates ainda abertos

- Inventário da fonte primária V5 efetivamente consultada, versão/errata e localizadores.
- Avaliação qualificada de direitos de marcas, cenário e elementos identificadores antes da distribuição.
- Homologação da bíblia narrativa e dos sistemas originais das três classes.
- Inspeção visual interativa em hardware-alvo e benchmark Mobile versus Compatibility.
- Revisão técnica independente de ambas as PRs.

Nenhuma PR é mesclada, fechada ou aprovada por este registro.

## Correção da validação na PR #2

A execução #67 (HEAD f12e8a49) e a execução #68 reprovaram a nova asserção documental porque ela procurava a frase “V5 é a referência canônica interna”, enquanto a visão do produto expressa a mesma decisão como “V5 como baseline canônica interna”. A expectativa do teste foi alinhada à frase real no commit 6fd2f68b0572e4707282bcb59d5bf0c683368fcb. Não houve falha nos testes de engine, câmera, classes ou ENet nos logs dessa execução; o único teste Node reprovado foi essa asserção. Uma execução nova no HEAD após esta atualização será a evidência válida.

A CI #69, executada no commit anterior, identificou uma segunda falha na própria asserção: a classe de caracteres entre linhas tinha barras duplicadas no literal regex. A expressão foi corrigida para usar [\s\S] com uma barra por sequência de escape. A nova execução deve validar o HEAD posterior a esta correção.
