# Cliente legado — Godot Engine 4.8

> **Protótipo histórico.** A engine oficial do VAMPIRE — DARK WORLD é Unreal Engine 5.9. Esta pasta preserva o código Godot 4.8 como referência temporária para os sistemas de personagem, combate, campanha e persistência implementados antes da migração. Não é o runtime oficial e não recebe novas funcionalidades.

## Conteúdo legado preservado no repositório

- Uma entidade `CharacterBody3D` e duas câmeras: isométrica e primeira pessoa.
- Perfis de Humano, Vampiro e Lobisomem.
- Ataque básico e habilidade inicial por classe.
- Sentinelas com perseguição/ataque simples, vida, morte e XP.
- Missão de eliminação, atributos, recurso, progressão e save/load local.
- Catálogo greybox de cinco regiões e quinze missões, ainda sem arte final.
- Harness ENet local para smoke test de transporte, sem multiplayer de produção.

## Executar a referência legada

Requer Godot 4.8.0 stable.

```bash
godot --editor --path game
godot --path game
```

Controles do protótipo: WASD mover; Espaço pular; V alternar câmera; 1/2/3 selecionar classe de teste; F atacar; Q habilidade; C ficha; F5 salvar; F9 carregar.

A troca de classe preserva a proporção atual de vida/recurso, mantém os cooldowns ativos e conserva nível/XP. Isso é comportamento do protótipo, não especificação final da nova versão.

## Limites

- As malhas e mapas são principalmente greybox/procedurais, não arte final.
- Não há modelos/rigs/animações/VFX/áudio de produção.
- A IA é simples e não usa navegação avançada.
- O multiplayer continua sendo apenas um harness local.
- Build/export/screenshot Godot são evidências do protótipo antigo, não da versão Unreal.
- Não copiar a arquitetura Nodes/GDScript literalmente: portar comportamento e dados para o modelo C++/Blueprint.
- Esta pasta só será removida quando a versão Unreal passar os gates de paridade, compilação e homologação.
