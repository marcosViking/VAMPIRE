> **ARQUIVO HISTÓRICO — Godot 4.8.** Este documento descreve um pacote de protótipo legado, não um build do cliente oficial Unreal Engine 5.9. Não distribuir como versão atual do jogo.

# VAMPIRE — DARK WORLD | Playtest 0.1.0

<aside> </aside>

**Versão:** `0.1.0-playtest.1`  
**Engine:** Godot 4.8.0  
**Plataforma do primeiro pacote:** Windows 10/11 x86_64  
**Estado:** build experimental, sem assinatura digital e sem homologação de hardware.

## O que está sendo testado

Esta versão permite avaliar o controle básico de um único personagem em uma pequena arena geométrica, alternando entre a câmera isométrica/aérea e a câmera em primeira pessoa. As três classes podem ser selecionadas para comparar silhuetas provisórias.

O pacote é uma prova técnica inicial. Não é uma demo completa nem uma versão de acesso antecipado.

## Como instalar e iniciar

1. Baixe o ZIP chamado `VAMPIRE-playtest-0.1.0-<commit>` na seção **Artifacts** da execução bem-sucedida do workflow Playtest Build.
2. Extraia o ZIP para uma pasta local, por exemplo `C:\Games\VAMPIRE-Playtest\`.
3. Execute `VAMPIRE-DARK-WORLD-0.1.0-playtest.1-Windows-x86_64.exe`.
4. Consulte `BUILD-INFO.txt` e `SHA256SUMS.txt` antes de relatar um problema.

O binário não é assinado digitalmente; o Windows pode exibir um aviso de reputação/SmartScreen. Não execute uma build cuja origem ou integridade você não tenha verificado.

## Controles

| Tecla/ação | Função |
|---|---|
| W / A / S / D | Movimentar |
| Espaço | Pular |
| V | Alternar entre isométrica e primeira pessoa |
| 1 | Aparência Humano |
| 2 | Aparência Vampiro |
| 3 | Aparência Lobisomem |
| Mouse | Olhar ao redor na primeira pessoa |
| Clique esquerdo | Capturar o cursor novamente na primeira pessoa |
| Esc | Liberar o cursor |

A alternância de câmera e classe altera a apresentação do mesmo personagem lógico; não cria fichas ou estados separados.

## Roteiro de teste

1. Inicie a cena e confirme que a câmera isométrica mostra o personagem e a arena.
2. Caminhe em todas as direções e pule perto dos obstáculos.
3. Pressione V e confira a primeira pessoa; clique na janela para capturar o mouse.
4. Movimente-se e gire a visão; pressione Esc para liberar o cursor.
5. Alterne entre as aparências com 1, 2 e 3.
6. Volte à câmera isométrica e confirme que o personagem e a posição permanecem os mesmos.
7. Feche e abra novamente para registrar qualquer falha de inicialização.

## O que ainda não existe

- Combate, armas funcionais, dano, alvos ou inimigos.
- Poderes sobrenaturais, transformação funcional ou habilidades de classe.
- Criador/ficha funcional, atributos, inventário, progressão ou missões.
- NPCs, IA, diálogos, mundo explorável ou os cinco mapas planejados.
- Save/load, servidor dedicado, contas, matchmaking, reconexão ou multiplayer de produção.
- Modelos finais, rigs, animações, VFX, áudio, HUD final ou assets finais de primeira pessoa.
- Benchmark comparativo dos renderizadores Mobile e Compatibility, requisitos mínimos de PC ou validação de taxa de quadros em hardware real.

As formas Humano/Vampiro/Lobisomem são silhuetas procedurais temporárias. O teste ENet da CI é local, com processos separados, e não é uma funcionalidade multiplayer disponível no executável.

## Enviar feedback

Abra uma Issue no repositório com:
- versão e SHA do commit indicados em `BUILD-INFO.txt`;
- Windows (edição/build), CPU, GPU e memória RAM;
- câmera e classe usadas;
- passos exatos para reproduzir;
- resultado esperado e resultado observado;
- captura de tela ou vídeo curto, se ajudar.

Não envie senhas, tokens, dados pessoais, saves privados ou arquivos de terceiros. Para falhas graves de segurança, use o canal descrito em `SECURITY.md`, não uma Issue pública.

## Integridade

O ZIP contém `SHA256SUMS.txt`. Em PowerShell, valide o executável com:

```powershell
Get-FileHash .\VAMPIRE-DARK-WORLD-0.1.0-playtest.1-Windows-x86_64.exe -Algorithm SHA256
```

Compare o valor com a linha correspondente em `SHA256SUMS.txt`.

## Aviso de distribuição

Esta build é experimental, não assinada, não homologada em hardware e destinada a avaliação técnica. A licença MIT e o aviso de copyright da Godot acompanham o pacote; eles não concedem licença sobre nomes, cenários, marcas ou outros elementos de terceiros que possam estar relacionados ao conceito do jogo. Veja `THIRD-PARTY-NOTICES.md`.
