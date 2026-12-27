# Processo de release

1. Confirmar escopo e milestone da release.
2. Conferir CI no commit exato.
3. Revisar alterações, dependências e licenças de assets.
4. Executar homologação funcional e testes de regressão.
5. Gerar build reproduzível e registrar plataforma, versão e SHA.
6. Preparar notas de release, limitações conhecidas e procedimento de rollback.
7. Publicar somente após autorização explícita da direção do projeto.

## Builds de teste

O Playtest 0.1.0 é uma prévia técnica, não uma release de produção. A branch `release/playtest-0.1.0` aciona `.github/workflows/playtest-build.yml` em cada push. O workflow executa validação Node.js, importação Godot 4.8.0, os testes headless de câmera/movimento, o boot da cena e o smoke test ENet; depois exporta o preset Windows Desktop em modo debug e envia o ZIP com `actions/upload-artifact`.

O artefato é retido por 30 dias na execução da GitHub Actions. O manifesto registra versão, SHA do commit, versão da engine e hashes SHA-256. A build não é assinada e ainda precisa ser testada em hardware real. Não publicar como release de produção nem promover a tag sem homologação funcional, revisão independente, verificação de direitos e autorização explícita.

O preset `game/export_presets.cfg` pode ser versionado e não deve conter credenciais. `.godot/export_credentials.cfg` permanece local e não deve ser enviado ao Git.

A fundação do repositório não produz nem declara uma build jogável; o Playtest 0.1.0 limita-se ao protótipo técnico descrito no seu guia.
