# Visão de arquitetura — Unreal Engine 5.9

## Estado atual

A engine oficial é Unreal Engine 5.9. O diretório `Unreal/` contém descritor, módulo, targets C++, GameMode, personagem base, inimigo base e persistência de personagem.

**Estado: port inicial de gameplay em código-fonte, ainda não compilado nem homologado no Editor.** O projeto não possui mapa de produção, Blueprint configurado, meshes de personagem, rigs/animações, UMG ou captura de runtime. O protótipo Godot em `game/` é legado temporário.

## Módulos e responsabilidades

- **GameMode:** seleciona `AVDWCharacter` como Pawn padrão.
- **Personagem:** um `ACharacter` mantém classe, nome, atributos, saúde, recurso, nível, experiência, posição e estado feral.
- **Câmeras:** Spring Arm + câmera ortográfica isométrica; pivô + câmera em perspectiva de primeira pessoa. Ambas pertencem ao mesmo Pawn.
- **Perfis de classe:** `BuildProfile` e `ApplyClassProfile` definem Humano, Vampiro e Lobisomem, incluindo vida, recursos, regeneração, ataque e habilidade.
- **Combate:** ataque básico em inimigo à frente; Disparo Tático (Humano), Toque Predatório (Vampiro) e Ruptura Feral (Lobisomem). Dano é aplicado pelo sistema de gameplay, não por VFX.
- **Inimigos:** `AVDWEnemyCharacter` tem vida, perseguição direta simples em espaço aberto, ataque, morte idempotente e recompensa de XP. AIAgent/NavMesh e comportamento tático ainda não foram implementados.
- **Progressão:** 100 XP por nível até o nível 99; atributos, vida e recurso são ampliados ao subir de nível.
- **Persistência:** `UVDWCharacterSaveGame`, schema versionado, validação de dados e posição antes de aplicar o save.
- **Apresentação:** Blueprint, Skeletal Mesh, Animation Blueprint, IK/retarget, meshes modulares, materiais e Niagara ainda precisam ser criados/configurados.
- **UI:** UMG para HUD e ficha, ainda pendente.
- **Mundo:** kit modular, materiais PBR, decals, iluminação e PCG auxiliar. Santa Bruma será a primeira fatia Unreal; os mapas Godot ainda não foram portados.
- **Rede futura:** servidor valida comandos, habilidades, dano, recursos, inventário e progressão; o jogo atual permanece single-player local.
- **Backend:** autenticação, contas, sessões e persistência online ficam fora do runtime do cliente.

## Invariantes

1. Uma ficha, um personagem lógico, um inventário e uma progressão nas duas câmeras.
2. Câmera altera apresentação e input, não regras ou resultados.
3. Classe e perspectiva são escolhas independentes.
4. Dados de gameplay não ficam presos a widgets, animações ou Blueprints de cenário.
5. Conteúdo narrativo, materiais, personagens, modelos, áudio e assets são originais ou licenciados.
6. Efeitos visuais não substituem informação mecânica nem prejudicam acessibilidade.
7. Toda feature distingue especificado, implementado, compilado, testado e homologado.
8. Nenhum merge é autorizado automaticamente pela CI.

## Pipeline visual

Blockout → kit modular/assets originais → materiais PBR → iluminação Lumen quando suportada → sombras → Niagara → animação → composição de câmera → perfis de escalabilidade → revisão visual manual.

Nanite, Lumen e PCG são ferramentas do pipeline, não substitutos de direção de arte. Usar fallback quando hardware/asset não suportar determinado recurso.

## Estado e evidência

- Código C++ de personagem, inimigo, habilidades e save existe em `Unreal/Source`.
- `npm run validate:unreal` e testes Node validam estrutura e contratos de fonte, não sintaxe/ABI/compilação real.
- A CI principal também executa regressões do protótipo Godot legado; isso não constitui build Unreal.
- A compilação nativa depende de Windows self-hosted com Unreal Engine 5.9 e toolchain compatível, conforme `.github/workflows/unreal-build.yml`.
- A migração não está homologada enquanto não houver build real, mapa, assets e teste funcional/visual no runtime.
