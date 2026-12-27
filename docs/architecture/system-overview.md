# Visão de arquitetura — Unreal Engine 5.9

## Estado atual da migração

A engine oficial é Unreal Engine 5.9. O diretório `Unreal/` contém o descritor do projeto, targets C++, um módulo inicial, o Pawn com duas câmeras e configuração de input/renderização.

**Ainda não é uma fatia vertical jogável.** O projeto ainda precisa ser aberto e compilado no editor Unreal 5.9, receber um mapa inicial, assets importados, Blueprint de apresentação, animações, inimigos e sistemas de gameplay. O código Godot em `game/` é legado temporário e serve apenas como referência de comportamento até a paridade.

## Módulos e responsabilidades

- **Runtime C++:** contratos de gameplay, estado, movimento, combate autoritativo e componentes reutilizáveis.
- **Blueprints:** composição de atores, configuração de classes, inimigos, interação, VFX e iteração de conteúdo.
- **Personagem:** um único `ACharacter` mantém identidade, posição, movimento e estado; alterna entre câmera ortográfica e câmera em perspectiva.
- **Dados:** Data Assets tipados para classes, habilidades, itens, missões e configuração; Gameplay Tags para estados e consultas.
- **Câmera:** Spring Arm + Camera ortográfica para isométrico; Camera em perspectiva ligada ao mesmo Pawn para primeira pessoa.
- **Apresentação:** Skeletal Mesh, Animation Blueprint, IK/retarget, meshes modulares, materiais e Niagara; primeira pessoa pode usar braços/itens dedicados ligados à mesma ficha.
- **Combate:** sistemas de domínio separados de animação e efeitos. Avaliar GAS para habilidades/cooldowns/efeitos e futura replicação, sem declarar integração pronta.
- **UI:** UMG para HUD e ficha; controles e legibilidade precisam se adaptar à câmera e ao tamanho de tela.
- **Mundo:** kits modulares, materiais PBR, decals, iluminação e PCG auxiliar. Santa Bruma será a primeira fatia de produção.
- **Persistência:** save versionado com validação e migração de schema; nenhum dado de personagem depende de aparência ou animação.
- **Rede futura:** servidor valida comandos, habilidades, dano, recursos, inventário e progressão; replicar resultados autoritativos.
- **Backend:** autenticação, contas, sessões e persistência online ficam fora do runtime do cliente.

## Princípios invariantes

1. Uma ficha, um personagem lógico, um inventário e uma progressão nas duas câmeras.
2. Câmera altera apresentação e input, não regras ou resultados.
3. Classe e perspectiva são escolhas independentes.
4. Dados de gameplay não ficam presos a widgets, animações ou Blueprints de cenário.
5. Conteúdo narrativo, materiais, personagens, modelos, áudio e assets são originais ou licenciados.
6. Efeitos visuais não substituem informação mecânica nem prejudicam acessibilidade.
7. Toda feature distingue estado especificado, implementado, compilado, testado e homologado.
8. Nenhum merge é autorizado automaticamente pela CI.

## Pipeline visual desejado

Blockout → kit modular / assets originais → materiais PBR → iluminação Lumen (quando suportada) → sombras → Niagara → animação → composição de câmera → perfil de escalabilidade → revisão visual manual.

Nanite, Lumen e PCG são ferramentas do pipeline, não substitutos de direção de arte. Usar fallback quando hardware/asset não suportar determinado recurso.

## Estado e evidência

- O código em `Unreal/Source` é um bootstrap C++ inicial, não um jogo completo.
- `Unreal/Content/README.md` define a estrutura e os padrões para os assets.
- `game/` contém o protótipo Godot legado, ainda não portado.
- A CI atual pode validar estrutura e regressões do protótipo legado; isso não constitui build nem homologação Unreal.
- A build real do projeto Unreal depende de uma instalação autorizada do Unreal Engine 5.9 e do toolchain C++ compatível. Até existir runner com a engine, não declarar build Unreal automatizada.
