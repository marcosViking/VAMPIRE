# Processo de release

1. Confirmar escopo e milestone da release.
2. Conferir CI no commit exato.
3. Revisar alterações, dependências e licenças de assets.
4. Executar homologação funcional e testes de regressão.
5. Gerar build reproduzível e registrar plataforma, versão e SHA.
6. Preparar notas de release, limitações conhecidas e procedimento de rollback.
7. Publicar somente após autorização explícita da direção do projeto.

## Builds de teste

O Playtest 0.1.0 é a prova técnica de duas câmeras/movimento. O Playtest 0.2.0 é uma fatia vertical single-player com combate, classes, IA inicial, missão, XP, ficha e save/load local.

A branch `feat/vertical-slice-0.2.0` aciona `.github/workflows/playtest-build.yml`. O workflow executa validação Node.js, testes, importação Godot 4.8.0, smoke de câmeras, gameplay, boot da cena e ENet local; depois exporta Windows Desktop em modo debug e envia o ZIP com `actions/upload-artifact`.

O artefato é retido por 30 dias. O manifesto registra versão, SHA do commit, engine e hashes SHA-256. A build não é assinada e precisa de teste em hardware real. Não publicar como release de produção nem promover tag sem homologação funcional, revisão independente, verificação de direitos e autorização explícita.

O preset `game/export_presets.cfg` pode ser versionado e não deve conter credenciais. `.godot/export_credentials.cfg` permanece local.
