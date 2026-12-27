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

A branch `feat/vertical-slice-0.2.0` aciona `.github/workflows/playtest-build.yml`. O workflow executa validação Node.js, importação Godot 4.8.0, smoke de câmeras, gameplay, IA, HUD, missão, save/load, boot e ENet local. Exporta o cliente Windows e o harness Linux; no runner Linux, o binário servidor exportado é iniciado com dois clientes simultâneos. Em seguida, um job `windows-latest` baixa o artefato Windows daquela execução, valida commit de origem, branch, tree SHA e checksums e executa os testes headless de câmera, gameplay e boot dentro do executável exportado.

Os artefatos são retidos por 30 dias. O manifesto registra versão, commit de build, commit de origem, tree SHA, branch, engine e os checksums SHA-256. A build permanece debug e não assinada. O runner Windows prova execução do binário em ambiente Windows automatizado, mas não substitui inspeção gráfica, controles com usuário real, teste no hardware final nem benchmark. Não publicar como release de produção nem promover tag sem homologação funcional, revisão independente, verificação de direitos e autorização explícita.

O preset `game/export_presets.cfg` pode ser versionado e não deve conter credenciais. `.godot/export_credentials.cfg` permanece local.
