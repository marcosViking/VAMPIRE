# Design — VAMPIRE Playtest 0.1.0

- **Data:** 2026-12-26
- **Estado:** desenho da versão experimental, sem promoção a release de produção.
- **Base técnica:** HEAD `805877f36178d938ebd87d9be28056a33557ed5c` da branch `feat/pr-002-visual-engine`.
- **Branch isolada:** `release/playtest-0.1.0`.

## Intenção

Gerar uma versão que colaboradores possam executar em Windows x86_64 para avaliar o protótipo já existente: arena geométrica, personagem lógico único, movimentação básica, câmera isométrica e primeira pessoa e silhuetas temporárias de Humano, Vampiro e Lobisomem. O objetivo é coletar feedback de usabilidade e estabilidade, não simular uma demo completa.

## Abordagens consideradas

1. **Exportação manual/local:** rápida para quem tem Godot e templates instalados, mas não reproduzível nem adequada para distribuir a mesma build a testadores.
2. **Publicar diretamente a partir de main:** incorreto porque main contém somente o README inicial; perderia a implementação das duas PRs abertas e empilhadas.
3. **Branch isolada + exportação automatizada na CI:** escolhida. Parte do HEAD exato da PR #2 (que inclui o conteúdo da fundação da PR #1), não integra nenhuma PR e deixa cada artefato vinculado a commit, engine e hash.

## Escopo incluído

- Branch `release/playtest-0.1.0`, sem alterações em main ou nas PRs #1/#2.
- Versão identificada no `project.godot` como `0.1.0-playtest.1`.
- Preset Windows Desktop x86_64 versionado e sem credenciais.
- Pipeline com Node.js, validação estrutural, testes de domínio, importação e smoke tests Godot 4.8.0, rede local ENet e exportação Windows em modo debug.
- ZIP do executável, guia, avisos MIT/copyright de Godot, manifesto de build e SHA-256, retido como artefato temporário por 30 dias.
- Guia de teste com controles, passos de reprodução, limitações e instruções de feedback.
- Testes automatizados que impedem regressões na configuração de release e na política de segurança do workflow.

## Não objetivos

- Não implementar combate, poderes, NPCs, IA, ficha funcional, salvamento, progressão ou multiplayer de produção.
- Não criar assets finais nem declarar homologação de arte, performance ou compatibilidade de hardware.
- Não assinar o executável, publicar uma release pública ou criar uma tag de produto.
- Não afirmar licença ou afiliação com propriedades intelectuais de terceiros; não distribuir material protegido sem avaliação e autorização quando necessária.
- Não mesclar, fechar ou aprovar as PRs existentes.

## Arquitetura e operação

A exportação será realizada com Godot 4.8.0 e templates oficiais instalados pela action fixada em SHA. O preset é rastreado no Git; `.godot/export_credentials.cfg` e qualquer certificado permanecem locais. A build usa renderer Mobile, contém somente os recursos originais presentes no protótipo e será exportada em modo debug. O artefato é ZIP de Windows x86_64, armazenado no GitHub Actions por 30 dias.

## Riscos conhecidos

- O binário não é assinado; o Windows pode exibir avisos de reputação.
- Não há orçamento de hardware homologado nem benchmark Mobile/Compatibility.
- O primeiro-pessoa não tem braços/armas finais, nem o modo isométrico tem conteúdo de combate.
- O smoke ENet cobre somente um cliente local e não representa segurança ou escala de produção.
- Nomes/elementos identificadores de terceiros seguem sujeitos a análise de direitos. O pacote inclui avisos da engine; isso não é liberação jurídica do conteúdo do jogo.

## Critérios de aceite

- [ ] `npm run validate` e `npm test` aprovados no SHA da branch.
- [ ] Godot 4.8.0 confirma versão e importa o projeto sem erros.
- [ ] Smoke tests de duas câmeras/movimento, boot da cena e ENet passam.
- [ ] Exportação Windows Desktop x86_64 produz um executável não vazio.
- [ ] ZIP inclui guia, licença MIT, copyright, BUILD-INFO e SHA-256.
- [ ] Workflow retém o artefato por 30 dias e falha se não encontrar o ZIP.
- [ ] Teste manual em Windows real e revisão de direitos ainda serão registrados separadamente; não são presumidos pela CI.
