# Plano de migração — Unreal Engine 5.9

## Objetivo

Substituir o protótipo Godot por uma fatia vertical Unreal com qualidade visual de produção, preservando as regras aprovadas de VAMPIRE — DARK WORLD: três classes, uma ficha/entidade, duas câmeras, combate de ação, campanha, progressão e horror gótico.

## Estado de partida\n\n**Status: bootstrap técnico; ainda não é uma fatia vertical jogável.** O descritor e o código C++ precisam ser abertos/compilados no Unreal Editor 5.9.\n\n
- [x] Decisão oficial alterada para Unreal Engine 5.9.
- [x] Criado descritor `VampireDarkWorld.uproject` e módulo C++.
- [x] Criados Game/Editor targets.
- [x] Criado Pawn C++ com câmera isométrica ortográfica e primeira pessoa no mesmo personagem.
- [x] Registradas teclas de movimento, salto, troca de câmera, classes, ataque e habilidade.
- [x] Configuração inicial de renderer desktop e projeto.
- [ ] Abrir projeto no Unreal Editor 5.9.
- [ ] Gerar arquivos de projeto/compilar C++ no toolchain Windows.
- [ ] Criar mapa de entrada e Blueprint do personagem.
- [ ] Validar a alternância real das câmeras com modelo/mesh.
- [ ] Criar primeira captura gráfica com assets reais.

## Fases

### Fase 0 — congelamento e preservação
- Godot passa a ser legado de referência.
- Não adicionar novas funcionalidades no runtime Godot.
- Preservar regras, dados de campanha e testes como fonte de comportamento até a migração passar.
- Não apagar a implementação antiga enquanto não houver paridade comprovada.

### Fase 1 — projeto Unreal compilável
- Abrir `Unreal/VampireDarkWorld.uproject` no UE 5.9.
- Gerar Visual Studio project files e compilar Editor/Development.
- Resolver incompatibilidades do toolchain e validar GameMode/Pawn.
- Criar mapa de entrada vazio, GameInstance se necessário e fluxo de boot.
- Substituir chamadas de input de protótipo por Enhanced Input com Input Actions/Mapping Contexts versionados.

**Aceite:** Editor abre, projeto compila e o Pawn pode ser possuído no mapa de teste.

### Fase 2 — personagem e câmeras
- Blueprint derivado do `AVDWCharacter`.
- Mesh esquelético temporário licenciado/original com material consistente.
- Câmera isométrica com enquadramento/zoom/oclusão.
- Primeira pessoa com braços/itens, sway e opções de conforto.
- Um único Pawn, cápsula, posição e estado; troca sem duplicação ou reset.

**Aceite:** gravação de teste mostra a mesma entidade em ambos os modos; movimento/colisão continuam consistentes.

### Fase 3 — Santa Bruma visual
- Blockout do centro histórico e escala de navegação.
- Kit modular gótico: fachada, catedral, torres, portões, ruas, telhados, interiores e props.
- Materiais PBR e decals de desgaste/umidade.
- Lumen, Nanite e Virtual Shadow Maps em perfil High/Epic, com fallback validado.
- PCG para variação de detritos/vegetação/props secundários, não para pontos focais.
- Composição, névoa, iluminação prática, cor e pós-processamento com revisão artística.

**Aceite:** cena com assets artísticos aprovada por revisão visual manual; geometria de debug não pode representar a imagem final.

### Fase 4 — identidade das classes
- Três silhuetas/modelos diferenciados.
- Rigs e Animation Blueprints.
- Equipamentos e roupas modulares.
- Transformação de Lobisomem preservando identidade e estado.
- Animações de locomoção, combate, poderes e reação.
- Niagara para efeitos de poderes com opções de intensidade.

**Aceite:** as classes são reconhecíveis em isométrico e primeira pessoa e podem ser trocadas no ambiente de teste sem criar personagem paralelo.

### Fase 5 — combate e gameplay
- Portar atributos, vida, recursos e progressão.
- Ataque básico e habilidade distinta por classe.
- IA de inimigos com percepção, navegação, perseguição, ataque e morte.
- Feedback de dano, telegraphs, hit reactions e áudio.
- Avaliar GAS para cooldowns, custo, efeitos e replicação.

**Aceite:** loop de combate simples executável com inimigos e resultado determinístico dos sistemas de domínio.

### Fase 6 — campanha, save e interface
- Portar catálogo das cinco regiões e quinze missões.
- Criar Data Assets de regiões, missões e encontros.
- Save versionado e migrações.
- HUD, ficha e telas de menu em UMG.
- Controles de teclado/mouse e acessibilidade.

**Aceite:** missão inicia, conclui, salva, retoma e atualiza ficha/objetivo sem perda de estado.

### Fase 7 — qualidade e distribuição
- Perfis Low/Medium/High/Epic e benchmark.
- Build Windows x86_64 no editor/BuildGraph ou runner com Unreal instalado/licenciado.
- Testes C++/Automation e smoke tests de runtime.
- Capturas e vídeo de gameplay do build exato.
- Revisão de segurança, licenças e checklist de distribuição.

**Aceite:** build reproduzível, logs/testes anexados e aprovação manual. CI sem Unreal instalado não será reportada como compilação Unreal.

## Estratégia técnica inicial

- Unreal Engine 5.9.
- C++ para classes base e regras compartilhadas.
- Blueprints para apresentação, composição, protótipos de conteúdo e UI.
- Enhanced Input para mapeamento contextual.
- UMG para HUD/ficha.
- Data Assets e Gameplay Tags para dados.
- Nanite, Lumen, Virtual Shadow Maps e PCG como recursos opcionais do perfil visual desktop.
- Niagara para VFX.
- GAS será avaliado após a primeira habilidade vertical.

## Riscos

- **Hardware:** recursos UE5 de alto nível exigem GPU compatível com DX12/SM6 e memória; definir requisitos mínimos por benchmark.
- **Tempo de migração:** GDScript não é convertido automaticamente em C++/Blueprints.
- **Assets:** a engine não corrige arte genérica; a qualidade depende de arte, rig, animação, materiais, iluminação e composição.
- **Licença:** Unreal usa EULA proprietário e possíveis royalties, diferente da licença MIT da Godot. Revisar os termos da 5.9 antes de distribuição.
- **CI:** runner Linux comum não inclui editor/compilador Unreal. Não simular build Unreal por checagem de arquivos.

## Regra de corte

Só marcar a migração concluída quando houver build real do Unreal 5.9, runtime jogável, paridade de mecânicas mínimas e captura verificável do executável. A implementação Godot não deve ser removida antes desse gate.
