# Roadmap de produção

## Decisões atuais

- **Engine oficial:** Unreal Engine 5.9, conforme ADR-0001.
- **Runtime oficial:** C++/Blueprint em `Unreal/`.
- **Protótipo legado:** Godot 4.8 em `game/`, congelado para referência temporária.
- **Conteúdo:** original; V5 permanece como baseline interna somente do domínio Vampiro.
- **Plataforma inicial:** Windows x86_64 desktop; hardware mínimo depende de benchmark.

A decisão editorial não representa licença, parceria ou afiliação oficial. Direitos de marcas, cenário e elementos identificadores seguem como gate antes de distribuição.

## Histórico preservado

| Marco | Situação |
|---|---|
| PR #1 — Narrativa e conteúdo | Base documental, classes, ficha original e governança de conteúdo. |
| PR #2 — Câmeras Godot | Implementação histórica substituída pela ADR-0001; código permanece como referência. |
| PR #4 — Fatia vertical Godot 0.2.0 | Combate, habilidades, inimigos, missão, HUD, progressão e save/load do protótipo legado. |
| PR #8 — Visual Godot 0.3.0 | Proposta visual não integrada em `main` e não incluída nesta migração limpa; substituída pela direção de arte Unreal. |
| PR #9 — Migração Unreal 5.9 | Bootstrap C++ e primeira passagem de gameplay portados; compilação e runtime ainda pendentes. |

## Estado da migração Unreal

- [x] ADR-0001 torna Unreal Engine 5.9 a engine oficial.
- [x] Descritor `.uproject`, módulo e targets C++.
- [x] `AVDWGameMode` e `AVDWCharacter`.
- [x] Duas câmeras no mesmo Pawn, com pitch isolado em pivô de primeira pessoa.
- [x] Perfis de classe, atributos, vida, recurso e regeneração.
- [x] Ataque básico, habilidades iniciais, custos/cooldowns e forma feral.
- [x] `AVDWEnemyCharacter` com perseguição direta simples, ataque, morte e recompensa XP.
- [x] Progressão de nível e save/load local versionado.
- [x] Validação estática e testes Node para contratos Unreal.
- [x] Workflow opcional de compilação nativa em runner Windows com UE 5.9.
- [ ] Compilar Editor/Game no Unreal Engine 5.9.
- [ ] Criar mapa de teste e Blueprints derivados do personagem/inimigo.
- [ ] Validar câmera, movimento, combate, inimigo e persistência em runtime.
- [ ] Criar HUD/ficha UMG.
- [ ] Criar assets artísticos, rigs, animações e VFX.
- [ ] Produzir primeira captura real do runtime Unreal e obter aprovação visual.

## Próximas fases

1. **Build e runtime:** compilar C++ no UE 5.9, criar mapa de entrada e validar possessão/movimento/câmeras.
2. **Vertical slice visual:** Santa Bruma, kit modular gótico, catedral, ruas, materiais PBR, iluminação Lumen, Nanite quando compatível, névoa e composição artística.
3. **Personagens:** modelos esqueléticos, rigs, animações, roupas/equipamentos modulares, três identidades e transformação.
4. **Gameplay:** testar perfis/combate portados, evoluir IA para AIController/NavMesh e integrar feedback/áudio; avaliar GAS.
5. **Campanha:** portar cinco regiões/quinze missões para Data Assets, com progressão e save versionado.
6. **UI:** HUD, ficha, menus, acessibilidade e suporte às duas câmeras.
7. **Multiplayer:** autoridade de servidor, validação e replicação de gameplay após o loop single-player estabilizar.
8. **Qualidade:** perfis Low/Medium/High/Epic, benchmark, build Windows, testes e homologação.

Detalhes e gates estão em `docs/production/UNREAL-MIGRATION-PLAN.md`.

## Regras de avanço

- Não remover o protótipo Godot antes da paridade mínima no Unreal.
- Não declarar código C++ como compilado sem build real no UnrealBuildTool.
- Não declarar a CI estática como build Unreal.
- Não usar primitivas de debug como apresentação visual final.
- Uma fase termina com critérios atendidos, evidência verificável e revisão independente.
- Nenhum merge ou release é autorizado automaticamente pela CI.

## Gates externos

- Engine/toolchain autorizados e build compilada.
- Direitos/licenças de marcas, cenário, assets e plugins.
- Revisão do EULA Unreal e termos de terceiros.
- Benchmark e homologação em hardware definido.
- Revisão visual manual, acessibilidade e testes funcionais.
- Revisão independente e autorização explícita para merge/release.
