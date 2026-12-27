# ADR-0001 — Seleção da engine 3D

- **Status:** Em avaliação
- **Data:** 2026-12-22
- **Responsáveis:** Direção do projeto VAMPIRE

## Contexto
VAMPIRE – DARK WORLD é um RPG de ação 3D com câmera isométrica/aérea e single-player/multiplayer previstos. A engine afeta renderização, animação, ferramentas de conteúdo, física, rede, builds, licenciamento, custo e capacidade da equipe.

## Candidatas
| Critério | Unity | Unreal Engine | Godot |
|---|---|---|---|
| Ação 3D e câmera isométrica | Forte | Forte | Viável |
| Renderização de alto nível | URP/HDRP | Recursos avançados integrados | Exige composição cuidadosa |
| Multiplayer | Soluções oficiais e de terceiros | Replicação e servidor dedicado integrados | APIs integradas; escala deve ser validada |
| Pipeline de arte | Ecossistema amplo | Forte pipeline 3D | Ecossistema menor |
| Linguagem | C# | C++ e Blueprints | GDScript e C# |
| Complexidade operacional | Moderada | Alta | Moderada |
| Licença e custo | Verificar termos vigentes | Verificar termos vigentes | MIT |

## Decisão
Ainda não tomada. Exige protótipo comparável e avaliação das versões estáveis/LTS vigentes na data da escolha, requisitos de hardware, multiplayer, pipeline de assets, perfil da equipe e custos/licenças.

## Consequências
- A fundação permanece independente de engine.
- Não gerar cenas, scripts, projetos ou dependências específicos da engine até aprovação desta ADR.
- Após a decisão, atualizar ADR, README, CI e estrutura do cliente em PR própria.

## Critérios de aceite
- [ ] Comparação técnica com fontes oficiais atuais.
- [ ] Benchmark de câmera, locomoção, iluminação e cenário representativo.
- [ ] Teste de importação de personagem, rig e animação.
- [ ] Teste inicial de rede ou servidor dedicado.
- [ ] Verificação de hardware, licenciamento e distribuição.
- [ ] Aprovação explícita da direção do projeto.