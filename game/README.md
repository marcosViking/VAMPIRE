# Cliente 3D — Godot Engine 4.8

Esta pasta é destinada ao cliente 3D oficial do **VAMPIRE — DARK WORLD**, desenvolvido com **Godot Engine 4.8**, conforme a ADR-0001.

## Estado atual

A engine foi selecionada, mas isso não significa que o cliente jogável esteja implementado. O projeto Godot versionado, as cenas, os protótipos de câmera, a personalização modular, os benchmarks e a exportação headless permanecem critérios de entrega e homologação.

## Diretrizes obrigatórias

- Fixar e validar a versão Godot 4.8 no ambiente de desenvolvimento e CI.
- Manter um único personagem lógico e um único estado de gameplay para as duas perspectivas.
- Implementar câmera isométrica/aérea e câmera em primeira pessoa como rigs de apresentação do mesmo personagem.
- Separar domínio, apresentação, recursos tipados e integração de rede.
- Não duplicar ficha, inventário, progressão, recursos ou autoridade de combate ao trocar a câmera.
- Não declarar funcionalidades como concluídas sem teste reproduzível e evidência anexada à PR.

## Próximas entregas

1. Projeto Godot 4.8 mínimo, versionado e importável em modo headless.
2. Protótipo de personagem com duas câmeras alternáveis.
3. Cena de teste comum às duas perspectivas.
4. Perfis demonstrativos de Humano, Vampiro e Lobisomem.
5. Benchmark Mobile versus Compatibility.
6. Prova de conceito multiplayer com servidor dedicado headless.

## CI

O workflow de CI executa validação estrutural e testes Node.js em qualquer destino de Pull Request, inclusive PRs empilhadas. A validação de importação/exportação Godot será adicionada quando o projeto executável estiver versionado.

Consulte `docs/decisions/ADR-0001-engine-selection.md` e `docs/visual/camera-modes.md`.
