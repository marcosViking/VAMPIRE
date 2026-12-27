# Visual Pass legado 0.3.0 — Cidade Velha de Santa Bruma

> **Arquivo histórico do protótipo Godot 4.8.** A primeira passagem visual foi considerada insuficiente e substituída pela nova direção de arte em Unreal Engine 5.9. Não é especificação de assets finais nem estado visual do jogo atual.

## O que foi prototipado

- Catedral, torres, rosácea, portão ogival, casas, lampiões, fonte e cemitério.
- Céu noturno, lua, névoa, luz fria e pontos de luz.
- Silhuetas geométricas de Humano, Vampiro e Lobisomem.
- Sentinela Corrompida e view models simples em primeira pessoa.

## Implementação histórica

Os arquivos `game/scripts/gothic_visuals.gd`, `campaign_world.gd`, `main.gd`, `character_visual.gd` e `enemy_controller.gd` pertencem ao cliente legado. A cena foi composta principalmente por meshes procedurais em runtime.

## Por que foi substituída

A composição não atingiu o padrão de qualidade visual desejado para o produto. Uma engine mais capaz não produz arte final por si só: o novo padrão exige assets autorais/licenciados, materiais PBR, rigs, animações, iluminação e revisão manual.

## Direção atual

A produção visual oficial está em `docs/visual/art-direction.md` e `docs/visual/README.md`. A implementação do Unreal deve começar com blockout navegável e avançar para kits modulares, personagens esqueléticos, materiais, Lumen/Nanite quando suportados, Niagara e captura do runtime.
