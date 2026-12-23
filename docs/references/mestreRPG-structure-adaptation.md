# Adaptação estrutural da referência MestreRPG

## Princípio
O repositório MestreRPG foi consultado somente como referência de organização, documentação, governança, testes e automação. VAMPIRE é um produto independente.

## Padrões estruturais aproveitados
- Separação explícita entre áreas de produto.
- Documentação de arquitetura, decisões, produção e qualidade.
- Scripts de validação e testes dedicados.
- CI acionada por Pull Request.
- Templates de Issues e Pull Requests.
- Regras de contribuição e segurança.

## O que não será copiado
- Código de cliente, API, Socket.IO ou banco.
- Runtime ou interface de mesa virtual.
- Dados de campanhas, fichas, jogadores, backups ou arquivos privados.
- Assets, textos ou conteúdo de terceiros sem licença e autorização confirmadas.

## Regra de uso futuro
O MestreRPG poderá ser consultado como referência de domínio quando uma regra for validada e adequada ao jogo de ação. A regra deverá ser redesenhada para gameplay em tempo real e implementada no código próprio do VAMPIRE, sem dependência de runtime.