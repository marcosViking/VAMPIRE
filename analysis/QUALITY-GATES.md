# VAMPIRE — Quality Gates e Homologação

## Estados permitidos

- **PASS**: executado com sucesso e evidência anexada.
- **FAIL**: falha reproduzível; bloqueia a PR.
- **BLOCKED**: não foi possível executar por falta de runner, credencial, hardware ou dependência.
- **NOT APPLICABLE**: não se aplica ao escopo, com justificativa.
- **PENDING MANUAL**: exige teste humano em runtime ou aprovação editorial.

Não converter BLOCKED, PENDING MANUAL ou NOT APPLICABLE sem justificativa em PASS.

## Gate A — Fundação e código

- [ ] Estrutura e políticas do repositório validadas.
- [ ] `npm run validate` passou.
- [ ] `npm test` passou.
- [ ] Lint, tipagem e análise estática aplicáveis passaram.
- [ ] Dependências auditadas; nenhuma vulnerabilidade crítica/alta sem decisão documentada.
- [ ] Nenhum segredo, arquivo temporário, binário indevido ou asset sem procedência.

## Gate B — Unreal Engine 5.9

- [ ] Projeto `.uproject` detectado e versão de engine confirmada.
- [ ] UnrealHeaderTool (UHT) passou.
- [ ] UnrealBuildTool (UBT) compilou `VampireDarkWorldEditor` em Win64/Development.
- [ ] UBT compilou `VampireDarkWorld` em Win64/Development.
- [ ] Logs e artefatos da compilação foram preservados.
- [ ] Nenhuma falha foi substituída por validação estática.

Se o projeto Unreal estiver presente e o runner UE 5.9 não estiver disponível, este gate fica BLOCKED e a PR não está pronta para merge.

## Gate C — Gameplay e classes

Testar Humano, Vampiro e Lobisomem separadamente:
- [ ] movimento, aceleração, colisões e limites;
- [ ] ataque básico, alcance, cooldown e feedback;
- [ ] habilidade, custo, efeito e cancelamento;
- [ ] vida, recurso, morte, respawn quando aplicável;
- [ ] XP, nível, recompensas e progressão;
- [ ] pickups, inventário e limites;
- [ ] inimigos: percepção, perseguição, ataque, dano e morte idempotente.

## Gate D — Duas câmeras, um estado

- [ ] Alternar isométrica/FPS sem criar Pawn, ficha ou inventário paralelo.
- [ ] Posição, rotação relevante, vida, recurso, alvo, cooldowns e progressão permanecem consistentes.
- [ ] Controles e interação funcionam em ambas as perspectivas.
- [ ] Colisões, clipping, câmera, sensibilidade e transições foram testados.
- [ ] Capturas de tela ou vídeo do runtime acompanham a homologação.

## Gate E — IA, mundo e navegação

- [ ] NavMesh/pathfinding e desvio de obstáculos validados.
- [ ] Percepção visual/auditiva e perda de alvo verificadas.
- [ ] Estados de NPC e transições não geram loops ou ações impossíveis.
- [ ] Chefes e inimigos têm comportamento e dificuldade reproduzíveis.
- [ ] NPCs não atravessam geometria nem ficam presos em rotas comuns.

## Gate F — Persistência

- [ ] Save/load preserva personagem, classe, posição e progressão.
- [ ] Schema é versionado e migra dados antigos.
- [ ] Dados inválidos/corrompidos são rejeitados com segurança.
- [ ] Salvar/carregar durante estados críticos não duplica recompensas ou itens.

## Gate G — Multiplayer e segurança

Aplicável quando a PR altera rede ou estado compartilhado:
- [ ] Servidor autoritativo valida movimento, dano, recursos, inventário e progressão.
- [ ] Cliente não consegue conceder itens, XP ou dano arbitrariamente.
- [ ] Replicação, latência, perda de conexão e reconexão testadas.
- [ ] Sessões e dados persistentes têm validação e limites.
- [ ] Smoke ENet local não é apresentado como prova de multiplayer completo de gameplay.

## Gate H — Visual e desempenho

- [ ] Teste interativo no Editor e Standalone.
- [ ] Materiais, iluminação, sombras, VFX, áudio e animações inspecionados.
- [ ] FPS, frame time, memória e carregamento medidos em hardware identificado.
- [ ] Resolução, escalabilidade e configurações mínimas verificadas.
- [ ] Placeholders/greybox identificados; não reportar como arte final.

## Gate I — Conteúdo e distribuição

- [ ] Conteúdo original ou com licença e atribuição verificadas.
- [ ] Fontes editoriais e referências documentadas.
- [ ] Marcas, cenário e elementos identificadores de terceiros avaliados antes da distribuição.
- [ ] Nenhuma alegação de licença, parceria ou afiliação sem comprovação.

## Gate J — Decisão da PR

- [ ] Escopo e critérios de aceite atendidos.
- [ ] Diff revisado independentemente.
- [ ] Todos os gates aplicáveis PASS.
- [ ] BLOCKED/PENDING MANUAL resolvidos ou formalmente aceitos pela direção, sem declarar homologação completa.
- [ ] Riscos residuais documentados.
- [ ] Autorização explícita para merge registrada.

**Regra:** checks verdes significam que os checks executados passaram. Não significam, por si só, que o jogo está visualmente homologado, pronto para distribuição ou completo.
