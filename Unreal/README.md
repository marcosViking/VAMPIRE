# VAMPIRE — DARK WORLD | Unreal Engine 5.9

Este é o projeto oficial do cliente 3D. Abra `VampireDarkWorld.uproject` pelo Epic Games Launcher/Unreal Editor 5.9.

## Estado

O repositório contém o bootstrap C++ do runtime:
- módulo `VampireDarkWorld`;
- targets Game e Editor;
- `AVDWGameMode`;
- `AVDWCharacter` com câmera ortográfica isométrica e câmera em perspectiva de primeira pessoa;
- configuração básica de input e renderer desktop.

Isto ainda não constitui uma build jogável validada. Não há mapa de produção, Blueprint de personagem, meshes esqueléticas, rigs, animações, HUD, inimigos ou sistemas de combate portados para Unreal.

## Ambiente de desenvolvimento

- Unreal Engine 5.9.
- Windows x64.
- Toolchain C++ suportada pela versão do Unreal (Visual Studio 2026 conforme a matriz atual da Epic, ou Rider).
- Recomendação de memória/GPU deve seguir a documentação 5.9 e ser confirmada com benchmark do projeto.

## Primeira compilação

1. Instale Unreal Engine 5.9 e o toolchain C++ correspondente.
2. Abra `VampireDarkWorld.uproject`.
3. Gere os arquivos de projeto C++ quando o editor solicitar.
4. Compile o target Editor em Development.
5. Crie um mapa de teste e defina o GameMode `AVDWGameMode`.
6. Crie um Blueprint derivado de `AVDWCharacter`, atribua um mesh temporário e teste a troca de câmera.
7. Registre os logs, a versão exata da engine e o commit usado.

## Input inicial

| Ação | Tecla |
|---|---|
| Mover | WASD |
| Olhar na primeira pessoa | Mouse |
| Pular | Espaço |
| Alternar câmera | V |
| Selecionar Humano/Vampiro/Lobisomem (atalho de protótipo) | 1 / 2 / 3 |
| Solicitar ataque básico | F |
| Solicitar habilidade de classe | Q |

As chamadas de ataque e habilidade são eventos Blueprint de integração; ainda não implementam dano, cooldown ou poderes. Os atalhos de seleção de classe são ferramentas de protótipo, não uma mecânica final de troca de classe.

## Renderização

O preset inicial usa Deferred, Lumen, Nanite e Virtual Shadow Maps para avaliação desktop. Recursos devem receber perfis escaláveis e fallback. Não tratar a configuração inicial como benchmark nem como requisito final de hardware.
