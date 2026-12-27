# Roadmap de produção

## Decisões atuais

- **Engine oficial:** Unreal Engine 5.9, conforme ADR-0001.
- **Implementação oficial:** projeto C++/Blueprint em `Unreal/`.
- **Protótipo legado:** Godot 4.8 em `game/`, congelado para referência e regressão temporária.
- **Conteúdo:** original; V5 permanece apenas como baseline interna de pesquisa do domínio Vampiro.
- **Plataforma inicial:** Windows x86_64 desktop; requisitos mínimos finais dependem de benchmark.

A decisão editorial não declara licença, parceria ou afiliação oficial. Direitos de marcas, cenário e elementos identificadores seguem como gate antes de distribuição.

## Histórico preservado

| Marco | Situação |
|---|---|
| PR #1 — Narrativa e conteúdo | Base documental, classes, ficha original e governança de conteúdo. |
| PR #2 — Direção visual e engine | Primeira decisão Godot e protótipo de duas câmeras; decisão de engine agora substituída pela ADR-0001. |
| PR #4 — Fatia vertical Godot 0.2.0 | Combate local, habilidades iniciais, inimigos, missão, HUD, progressão e save/load. Este marco é o protótipo Godot legado preservado como referência. |
| PR #8 — Visual Alpha 0.3.0 | Reconstrução gótica procedural e representação de classes no protótipo legado. Não é arte final. |
| Migração UE 5.9 | Nova linha oficial; bootstrap C++ criado, ainda não compilado no Unreal Editor. |

## Estado da migração Unreal

- [x] Registrar a decisão oficial Unreal Engine 5.9.
- [x] Criar descritor `.uproject`, módulo e targets C++.
- [x] Criar `AVDWGameMode` e `AVDWCharacter`.
- [x] Preparar câmera isométrica ortográfica e primeira pessoa no mesmo Pawn.
- [x] Preparar configuração inicial de input e renderização desktop.
- [ ] Abrir o projeto no Unreal Editor 5.9.
- [ ] Compilar targets Editor e Game com toolchain suportado.
- [ ] Criar mapa de teste e Blueprint de personagem.
- [ ] Validar troca de câmera, movimento, colisão e visibilidade.
- [ ] Criar primeira captura com assets artísticos reais.

## Fases de produção

1. **Fatia técnica:** compilar o projeto Unreal, criar o mapa de entrada, validar Pawn/câmeras e input.
2. **Vertical slice visual:** produzir kit modular gótico, catedral e ruas de Santa Bruma, materiais PBR, Lumen/Nanite/Virtual Shadow Maps quando suportados, névoa, iluminação e composição artística.
3. **Personagens:** modelos esqueléticos, rigs, animações, roupas/equipamentos modulares, três identidades de classe e transformação.
4. **Gameplay:** portar atributos, recursos, ataque, habilidades, IA inimiga, morte, feedback, XP e progressão; avaliar GAS.
5. **Campanha:** portar cinco regiões/quinze missões, dados, encontros e save versionado.
6. **UI:** HUD, ficha, menus, feedback, acessibilidade e suporte às duas câmeras.
7. **Multiplayer:** arquitetura de servidor autoritativo, validação e replicação de gameplay, após o loop single-player estabilizar.
8. **Qualidade:** perfis Low/Medium/High/Epic, benchmark, build Windows, testes, captura e homologação.

Detalhes, gates e responsáveis estão em `docs/production/UNREAL-MIGRATION-PLAN.md`.

## Regras de avanço

- Não remover o protótipo Godot antes da paridade mínima no Unreal.
- Não declarar o bootstrap como jogo jogável ou como compilado sem build real.
- Não declarar a CI como build Unreal enquanto não houver runner com Unreal 5.9 instalado e autorizado.
- Não usar primitivas de debug como apresentação visual final.
- Uma fase só termina com critérios atendidos, evidência verificável e revisão.
- Nenhum merge é autorizado automaticamente pela CI.

## Gates externos

- Revisão editorial do universo, ficha e conteúdo original.
- Avaliação de direitos/licenças de marcas, cenário e assets.
- Revisão do EULA Unreal e dos termos dos assets antes de distribuição.
- Benchmark em hardware mínimo definido.
- Homologação manual de gameplay, visual e acessibilidade.
- Revisão independente e autorização explícita para merge.
