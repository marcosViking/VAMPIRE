# Cliente legado — Godot Engine 4.8

<aside>
Esta pasta preserva o protótipo Godot usado antes da decisão de migração para Unreal Engine 5.9. **Não é mais o runtime oficial nem recebe novas funcionalidades.**
</aside>

## Conteúdo legado preservado

O protótipo 0.2.0/Visual Alpha 0.3.0 contém:
- uma entidade `CharacterBody3D` com câmera isométrica e primeira pessoa;
- perfis de Humano, Vampiro e Lobisomem;
- combate local, habilidades iniciais, inimigos, missão e progressão;
- HUD, ficha e save/load local;
- campanha greybox de cinco regiões e quinze missões;
- reconstrução procedural da Cidade Velha de Santa Bruma;
- smoke tests de câmera, apresentação, gameplay e rede ENet local.

Esses arquivos servem como referência para portar comportamento, regras e dados. Não copiar a arquitetura Godot literalmente para Unreal.

## Executar somente a referência legada

Requer Godot **4.8.0 stable**.

    godot --editor --path game
    godot --path game

No protótipo legado, a troca de classe preserva a proporção atual de vida e recurso, mantém os cooldowns ativos e conserva nível/XP. Isso é comportamento do protótipo, não a especificação final de troca de classe.\n\nControles legados: WASD mover; Espaço pular; V alternar câmera; 1/2/3 selecionar classe de teste; F atacar; Q habilidade; C ficha; F5 salvar; F9 carregar.

## Estado e limitações

- As malhas são majoritariamente procedurais e não representam arte final.
- O cliente não é multiplayer de produção.
- Build/export e screenshot neste diretório são evidência do protótipo Godot, não da versão Unreal.
- Os testes Godot podem continuar como regressão de referência enquanto a paridade Unreal é implementada.
- Esta pasta só será removida após a fatia vertical Unreal passar os gates de migração, gameplay e revisão visual.
