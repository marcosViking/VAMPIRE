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

## VAMPIRE — DARK WORLD / Unreal Engine 5.9

- O cliente oficial fica em `Unreal/VampireDarkWorld.uproject`.
- Código central de runtime deve ser C++ tipado e testável; Blueprints são usados para composição, UI, VFX e conteúdo.
- Não introduzir assets sem procedência/licença no registro `docs/assets/ASSET-REGISTER.md`.
- `game/` é o protótipo Godot legado: não adicionar novas funcionalidades nele.
- Antes de declarar uma alteração Unreal pronta, execute `npm run validate`, `npm run validate:unreal`, `npm test` e compile Editor/Game no Unreal Engine 5.9 quando o runner nativo estiver disponível.
- A validação estática de arquivos não substitui a compilação UHT/UBT ou a execução real no Editor.
