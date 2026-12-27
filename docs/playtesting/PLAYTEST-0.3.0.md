# Playtest legado 0.3.0 — Godot

> **Não é um playtest da engine oficial.** Este guia refere-se apenas ao protótipo experimental Godot 4.8 criado antes da migração aprovada para Unreal Engine 5.9. Não distribuir este artefato como build atual do VAMPIRE.

## Escopo histórico

O pacote 0.3.0 continha a reconstrução procedural da Cidade Velha de Santa Bruma, silhuetas geométricas das três classes, Sentinelas, HUD e loop de combate inicial. As malhas e materiais eram gerados em runtime e não atingiam o padrão artístico desejado.

## Como identificar

- Engine: Godot Engine 4.8.0.
- Projeto: `game/project.godot`.
- Versão: `0.3.0-visual-alpha.1`.
- Builds/screenshot: evidência somente do protótipo legado.

## Estado atual

O protótipo está congelado em `game/` para referência de regras e regressão. A implementação oficial migra para `Unreal/VampireDarkWorld.uproject`. Não usar os artefatos deste guia como build da migração.

O playtest Unreal só poderá ser publicado após:
- compilação real no Unreal Engine 5.9;
- mapa e Blueprint do personagem;
- modelos, materiais e animações;
- loop de gameplay e save/load;
- captura do runtime com proveniência e validação em hardware.
