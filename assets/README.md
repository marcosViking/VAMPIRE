# Pipeline de assets — VAMPIRE: DARK WORLD

A produção visual oficial usa Unreal Engine 5.9. Os assets serão importados e organizados em `Unreal/Content/`.

## Estrutura recomendada

- `Characters/`: Skeletal Meshes, Skeletons, rigs, Animation Blueprints, roupa, cabelo, acessórios e variantes por classe.
- `Environment/SantaBruma/`: kits modulares, fachadas, catedral, ruas, interiores e landmarks.
- `Environment/Props/`: mobiliário, sinalização, detritos, objetos de missão e props.
- `Materials/`: materiais mestres PBR e instâncias.
- `Textures/`: texturas, máscaras, packed maps e decals.
- `VFX/`: Niagara systems, materiais e efeitos de poderes.
- `Audio/`: ambientes, efeitos, vozes e música.
- `UI/`: fontes licenciadas, ícones e elementos UMG.
- `Blueprints/`: atores compostos, inimigos, GameMode e interação.
- `Data/`: Data Assets, Gameplay Tags e configurações.

## Procedência e licenças

Cada asset incorporado deve constar em `docs/assets/ASSET-REGISTER.md` com autor, fonte, licença, versão, restrições, uso e comprovação. Conteúdo gratuito não implica licença de redistribuição. Não incluir conteúdo protegido sem permissão.

## Critério visual

Primitivas e geometria de debug são permitidas somente no blockout e nos testes. Personagens, arquitetura focal e imagens oficiais do jogo devem usar assets artísticos, materiais, iluminação e composição revisados. Capturas devem vir do runtime Unreal e identificar o commit/versão correspondente.

## Histórico

`game/scripts/gothic_visuals.gd` e outras malhas procedurais em Godot são assets/implementações do protótipo legado. Não são o pipeline nem a arte final do Unreal.
