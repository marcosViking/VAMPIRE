# VAMPIRE — Engineering Analysis

Esta camada padroniza auditoria, testes, evidências e decisão de prontidão das Pull Requests de VAMPIRE — DARK WORLD.

## Escopo

A análise é específica para um RPG de ação 3D com duas perspectivas no mesmo personagem lógico, três classes jogáveis e evolução para multiplayer autoritativo.

- Engine de produção: Unreal Engine 5.9, conforme a linha de migração registrada nas PRs #10 e #11.
- Godot 4.8: protótipo legado; seus testes são regressão histórica e não comprovam compilação ou runtime Unreal.
- Classes: Humano, Vampiro e Lobisomem.
- Câmeras: isométrica e primeira pessoa, compartilhando personagem, inventário, progressão e estado.
- Conteúdo, arte, áudio e marcas de terceiros: verificar origem, licença e governança antes da distribuição.

## Camadas de auditoria

1. **Repository** — estrutura, scripts, documentação, arquivos e políticas.
2. **Code** — qualidade, contratos, erros e consistência.
3. **Engine** — projeto Unreal, UHT/UBT e targets Editor/Game.
4. **Gameplay** — movimento, colisões, combate, habilidades, inimigos, itens e progressão.
5. **Dual camera** — alternância de perspectiva sem duplicar ou perder estado.
6. **AI** — percepção, navegação, estados, pathfinding e comportamento de NPCs.
7. **Persistence** — save/load, migração de schema e recuperação.
8. **Networking** — autoridade do servidor, replicação, validação, reconexão e segurança.
9. **Visual / Performance** — inspeção em runtime, iluminação, materiais, animações, FPS, memória e hardware-alvo.
10. **Release** — evidências, riscos, revisão independente e decisão de merge.

## Comandos

```bash
npm run validate
npm test
node scripts/analyze-repository.mjs
```

A compilação Unreal precisa de runner Windows autorizado com Unreal Engine 5.9 instalado e configurado. A ausência desse runner é um bloqueio explícito; testes Node, contratos estáticos ou smoke tests Godot não substituem UHT/UBT.

## Relatórios

Cada execução da workflow **VAMPIRE Engineering Analysis** publica no resumo do GitHub:
- revisão analisada;
- presença de projeto Unreal;
- validações executadas;
- limitações e gates externos.

Consulte [QUALITY-GATES.md](QUALITY-GATES.md) para os critérios de aceite.
