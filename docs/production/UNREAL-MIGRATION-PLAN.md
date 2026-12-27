# Plano de migração — Unreal Engine 5.9

## Objetivo

Substituir o protótipo Godot por uma fatia vertical Unreal com direção visual de produção, preservando as regras aprovadas: três classes, uma ficha/entidade, duas câmeras, combate de ação, campanha, progressão e horror gótico.

## Estado atual — 27/12/2026

<badge>Port inicial em código-fonte; build Unreal pendente</badge>

### Estrutura e runtime C++

- [x] ADR-0001 alterada: Unreal Engine 5.9 é a engine oficial.
- [x] Descritor `VampireDarkWorld.uproject`, módulo e targets Game/Editor.
- [x] `AVDWGameMode` e `AVDWCharacter`.
- [x] Câmera isométrica ortográfica e primeira pessoa no mesmo Pawn.
- [x] Primeiro pivô de câmera para pitch isolado na primeira pessoa.
- [x] Perfis de Humano, Vampiro e Lobisomem com atributos e recursos.
- [x] Ataque básico, custos/cooldowns e habilidades iniciais das três classes.
- [x] Regeneração de recursos, cura do Toque Predatório e estado feral temporário.
- [x] `AVDWEnemyCharacter`: perseguição direta simples, ataque, vida, morte e recompensa XP.
- [x] XP/nível e evolução inicial dos atributos.
- [x] Save/load local versionado e validação dos campos.
- [x] Smoke de fonte estática Node e testes de contrato do projeto Unreal.
- [ ] Compilar Editor e Game no Unreal Engine 5.9.
- [ ] Testar runtime com um Pawn possuído e inimigos em mapa.
- [ ] Criar e configurar Blueprints de apresentação/personagens.

### Conteúdo visual e mundo

- [ ] Criar mapa Unreal de entrada.
- [ ] Criar blockout navegável de Santa Bruma.
- [ ] Produzir kit modular gótico, catedral, ruas, interiores e pontos focais.
- [ ] Integrar modelos esqueléticos, rigs e animações das três classes.
- [ ] Criar materiais PBR, iluminação, decals, Niagara e composição.
- [ ] Criar HUD/ficha UMG e telas de menu.
- [ ] Produzir captura do runtime e obter aprovação visual manual.

### Sistemas ainda não portados

- [ ] Catálogo da campanha (cinco regiões/quinze missões) em Data Assets.
- [ ] Save da campanha e migrações de schema.
- [ ] IA com navegação/obstáculos e comportamento tático.
- [ ] Interação, inventário, equipamentos e criação de personagem completa.
- [ ] Multiplayer autoritativo de gameplay e backend.

## Fases

### Fase 0 — preservação do legado

- Godot 4.8 fica congelado como referência temporária.
- Não adicionar novas funcionalidades ao runtime Godot.
- Preservar regras, dados de campanha e testes como fonte de comportamento até a paridade Unreal.
- Não remover a implementação antiga antes dos gates de migração.

### Fase 1 — build nativa Unreal

- Abrir `Unreal/VampireDarkWorld.uproject` no UE 5.9.
- Gerar arquivos de projeto e compilar Editor/Development e Game/Development.
- Corrigir erros reais de UHT/UBT, toolchain, API e configuração.
- Criar mapa de entrada, PlayerStart e configuração de GameMode/Pawn.
- Confirmar que o Pawn é possuído e que as duas câmeras alternam sem duplicar estado.

**Aceite:** builds Editor e Game passam em Win64; log, engine version, toolchain e commit anexados; runtime inicia e possui o personagem.

### Fase 2 — personagem, câmeras e input

- Blueprint derivado de `AVDWCharacter`.
- Mesh esquelético e materiais temporários originais/licenciados.
- Câmera isométrica com zoom, oclusão, limites e enquadramento.
- Primeira pessoa com braços/itens, sway e opções de conforto.
- Migrar Axis/Action Mappings iniciais para Enhanced Input com Input Actions/Mapping Contexts.
- Validar movimento, colisão, yaw e pitch em ambos os modos.

**Aceite:** gravação do runtime mostra a mesma entidade e o mesmo estado nas duas perspectivas.

### Fase 3 — Santa Bruma visual

- Blockout do centro histórico, navegação e escala.
- Kit modular gótico: fachadas, catedral, torres, portões, ruas, telhados, interiores e props.
- Materiais PBR, variações, decals de desgaste/umidade e texturas com escala correta.
- Lumen, Nanite e Virtual Shadow Maps em perfil High/Epic, com fallback validado.
- PCG para vegetação/detritos/props secundários; pontos focais compostos manualmente.
- Névoa, iluminação prática, pós-processamento, cor e composição com revisão artística.

**Aceite:** cena artística aprovada manualmente; geometria de debug não pode representar imagem final.

### Fase 4 — identidade das classes

- Modelos/rigs/Animation Blueprints distintos para Humano, Vampiro e Lobisomem.
- Roupas, equipamentos e acessórios modulares.
- Transformação de Lobisomem preservando identidade e estado.
- Animações de locomoção, combate, poderes e reação.
- Niagara para efeitos com opções de intensidade.

**Aceite:** três classes reconhecíveis nas duas câmeras, sem criar personagem lógico paralelo.

### Fase 5 — combate e gameplay

- Validar no runtime os perfis, recursos, ataque, habilidades, cooldowns, cura e forma feral já portados em C++.
- Substituir a perseguição direta inicial por AIController, NavMesh e comportamento de combate adequado.
- Adicionar feedback, telegraphs, hit reactions e áudio.
- Avaliar GAS para custos, cooldowns, efeitos e replicação.

**Aceite:** loop executável e testado com inimigos e resultados determinísticos dos sistemas de domínio.

### Fase 6 — campanha, save e UI

- Portar cinco regiões/quinze missões para Data Assets.
- Criar encontros, objetivos e progressão de campanha.
- Save versionado de campanha e migrações.
- HUD/ficha UMG e menus.
- Acessibilidade e controles configuráveis.

**Aceite:** missão inicia, conclui, salva, retoma e atualiza ficha/objetivos sem perda de estado.

### Fase 7 — qualidade e distribuição

- Perfis Low/Medium/High/Epic e benchmark.
- Build Windows x86_64 reproduzível.
- Testes C++/Automation e smoke de runtime.
- Capturas/vídeo do build exato.
- Revisão de segurança, licenças e checklist de distribuição.

**Aceite:** build reproduzível, logs/testes anexados, homologação manual e autorização de release.

## CI e build nativa

- A CI comum executa testes Node e valida contratos de fonte/estrutura; também mantém testes do protótipo Godot como regressão histórica.
- `npm run validate:unreal` **não é compilação UnrealBuildTool**.
- `.github/workflows/unreal-build.yml` compila targets Editor/Game somente quando há runner Windows self-hosted com label `unreal-5.9` e variável `VAMPIRE_UNREAL_RUNNER_ENABLED=true`.
- O runner deve ter Unreal Engine 5.9 licenciado/instalado e toolchain compatível. Sem runner, a etapa não comprova build.

## Estratégia técnica

- Unreal Engine 5.9.
- C++ para domínio, estado, combate e sistemas críticos.
- Blueprints para apresentação, composição, VFX e conteúdo.
- UMG para HUD/ficha.
- Data Assets e Gameplay Tags para dados de jogo.
- Enhanced Input como objetivo do input contextual.
- Niagara para efeitos.
- Nanite/Lumen/Virtual Shadow Maps/PCG conforme suporte e orçamento.
- GAS será avaliado após a primeira habilidade vertical.

## Riscos

- **Build:** código C++ ainda precisa de compilação UHT/UBT e correções na engine real.
- **Hardware:** recursos UE5 de alto nível exigem GPU compatível; definir requisitos mínimos por benchmark.
- **Migração:** GDScript não é convertido automaticamente; preservar legado até paridade.
- **Arte:** engine não corrige arte genérica; qualidade depende de assets, rig, animação, materiais, iluminação e composição.
- **IA:** a perseguição C++ atual é simples e não navega por obstáculos.
- **Licença:** Unreal usa EULA proprietário e possíveis royalties. Revisar termos e restrições de assets antes de distribuição.
- **CI:** runner Linux comum não inclui Unreal Editor/toolchain. Não simular build Unreal por checagem de arquivos.

## Regra de corte

Só marcar a migração concluída quando houver build real Unreal 5.9, runtime jogável, paridade mínima de gameplay, mapa/arte revisados e captura verificável do executável. A implementação Godot não deve ser removida antes desse gate.
