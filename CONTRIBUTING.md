# Como contribuir

## Regra geral
Toda mudança entra por Pull Request para main. Não faça commits diretos em main e não habilite auto-merge sem autorização explícita da direção do projeto.

## Fluxo obrigatório
1. Abra ou identifique uma Issue com objetivo e critérios de aceite.
2. Atualize a branch local a partir de main.
3. Crie uma branch pequena e descritiva.
4. Implemente somente o escopo aprovado.
5. Execute testes, validações e build aplicáveis.
6. Abra uma PR com motivação, escopo, testes e riscos.
7. Corrija os achados e aguarde CI e revisão.
8. Faça merge somente após autorização explícita.

## Nomes de branches
- feat/<resumo>: funcionalidade
- fix/<resumo>: correção
- docs/<resumo>: documentação
- test/<resumo>: testes
- refactor/<resumo>: refatoração
- build/<resumo>: ferramentas e CI

## Commits
Use mensagens curtas e consistentes, preferencialmente Conventional Commits: feat, fix, test, docs, refactor e build.

## Critérios para abrir PR
- Objetivo principal e escopo delimitado.
- Testes incluídos ou justificativa para sua ausência.
- Nenhum segredo, dado pessoal ou asset sem licença confirmada.
- ADR e documentação atualizados quando houver mudança arquitetural.
- Mudanças multiplayer consideram autoridade do servidor e validação de entradas.

CI verde não substitui revisão de código nem homologação funcional.