# Conteúdo Unreal

Assets do cliente Unreal Engine 5.9 ficam nesta pasta. A primeira fatia jogável usa meshes primitivas da própria Engine como placeholders de runtime; elas não representam arte final.

## Estrutura-alvo

- `Characters/`: meshes esqueléticas, rigs, animações, materiais e variantes das três classes.
- `Environment/SantaBruma/`: modular kit gótico, catedral, ruas, interiores e props.
- `Materials/`: materiais mestres e instâncias.
- `VFX/`: Niagara systems e materiais de efeitos.
- `Audio/`: ambientes, efeitos e música original/licenciada.
- `UI/`: widgets UMG, ícones e fontes com origem/licença.
- `Blueprints/`: composição de atores, GameMode, inimigos e elementos de cena.
- `Input/`: Input Actions e Mapping Contexts para Enhanced Input.
- `Data/`: Data Assets, Gameplay Tags e configuração de classes/habilidades.

## Padrão visual

Não tratar primitivas de debug, cubos ou malhas geradas em runtime como arte final. A primeira fatia deve usar kits modulares com escala coerente, materiais PBR, decals, iluminação narrativa, silhuetas artísticas e pós-processamento controlado.

Cada asset importado deve registrar origem, autor/fabricante, licença, versão e restrições de redistribuição em `docs/assets/ASSET-REGISTER.md`. Não commitar DerivedDataCache, arquivos intermediários ou conteúdo protegido sem permissão.
