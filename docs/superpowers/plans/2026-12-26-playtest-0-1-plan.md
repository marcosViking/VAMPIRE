# Plano — Playtest 0.1.0

## Base e isolamento
- [x] Criar branch `release/playtest-0.1.0` a partir do HEAD da PR #2.
- [x] Preservar main e PRs existentes.
- [x] Confirmar os workflows e os testes atuais antes das mudanças.

## Preparação da release
- [x] Identificar o versionamento do projeto como `0.1.0-playtest.1`.
- [x] Permitir versionar somente `game/export_presets.cfg`; manter credenciais de exportação ignoradas.
- [x] Adicionar guia, design, plano e avisos de terceiros.
- [x] Criar preset Windows Desktop x86_64.
- [x] Criar script de exportação, manifesto e ZIP com SHA-256.
- [x] Criar testes Node da configuração/pipeline.
- [x] Criar workflow com actions fixadas em SHA, permissões mínimas e retenção de 30 dias.

## Verificação
- [ ] `npm run validate` e `npm test` via Actions.
- [ ] Importação Godot 4.8.0.
- [ ] Smoke de câmera/movimento, boot principal e smoke ENet local.
- [ ] Exportação Windows debug, ZIP e hashes.
- [ ] Conferir o resultado e os arquivos do artefato na execução da Actions.
- [ ] Se o workflow falhar, inspecionar logs, corrigir na mesma branch e repetir.

## Critérios finais
- [ ] Artefato baixável de Windows x86_64 disponível na execução de CI.
- [ ] SHA do commit e SHA-256 do arquivo documentados.
- [ ] Limitações e aviso de build não assinada comunicados.
- [ ] Opcional: abrir PR draft da branch de teste para revisão; não mesclar.
