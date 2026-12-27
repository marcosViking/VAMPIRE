# Processo de release — Unreal Engine 5.9

1. Confirmar escopo, milestone e versão.
2. Conferir CI no commit exato.
3. Compilar os targets Editor e Game em runner Windows com Unreal Engine 5.9.
4. Revisar alterações, dependências, procedência e licenças de assets/plugins.
5. Executar testes C++/Automation e smoke tests no runtime.
6. Homologar gameplay, controles, acessibilidade e visual em hardware-alvo.
7. Gerar pacote Windows reproduzível e registrar versão completa da engine, commit, tree SHA e checksums.
8. Preparar notas de release, limitações conhecidas e rollback.
9. Publicar somente após revisão independente, gate de direitos/licenças e autorização explícita.

## Build Unreal

A workflow `.github/workflows/unreal-build.yml` compila `VampireDarkWorldEditor` e `VampireDarkWorld` quando existe runner self-hosted Windows com label `unreal-5.9` e a variável `VAMPIRE_UNREAL_RUNNER_ENABLED=true`. Configure `UNREAL_ENGINE_5_9_ROOT` com a instalação autorizada do engine. Sem esse runner, a etapa fica ignorada; a CI não declara compilação aprovada.

A workflow não empacota ainda um jogo final: mapa, assets, Blueprint de apresentação, UMG, campanha e homologação continuam pendentes.

## Builds legadas

Os workflows `Godot Legacy Playtest Build` e `Godot Legacy Prototype Screenshot` podem ser executados manualmente apenas para reproduzir evidências do antigo protótipo Godot. Seus executáveis e screenshots não são release do jogo atual nem evidência da migração Unreal.

## Requisitos para publicar

- engine e toolchain identificados;
- commit/branch/tree e hashes no manifesto;
- artefato reproduzível;
- teste nativo no alvo de distribuição;
- revisão visual a partir do runtime, não somente do editor;
- licenças da Unreal e de cada asset/plugin verificadas;
- binário assinado, política de atualização e rollback aprovados;
- autorização explícita para publicação.
