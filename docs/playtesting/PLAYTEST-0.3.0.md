# VAMPIRE — DARK WORLD | Visual Alpha 0.3.0

**Versão:** `0.3.0-visual-alpha.1`  
**Engine:** Godot 4.8.0  
**Cliente:** Windows 10/11 x86_64  
**Tipo:** build experimental de depuração, não assinada e sem homologação de hardware.

Esta é uma build single-player local; não é multiplayer de produção nem uma demo comercial.

## O que mudou nesta versão

A Visual Alpha 0.3.0 é a primeira passagem de reconstrução visual integrada ao projeto. Ela mantém a campanha, combate, progressão e saves do protótipo e introduz:

- Cidade Velha de Santa Bruma com nave e torres da catedral, rosácea, janelas ogivais, portão, casas medievais, lampiões, fonte, cemitério, ferro e poças.
- Céu noturno procedural, lua, luz fria, névoa, glow e gradação de cor.
- Materiais procedurais para pedra, paralelepípedos, metal, tecido e vitrais emissivos.
- Silhuetas de Humano, Vampiro e Lobisomem com armadura/roupas, detalhes faciais e acessórios.
- Mãos e apresentação de equipamento em primeira pessoa para as três classes.
- Estado feral do Lobisomem com alteração de silhueta e aura.
- Sentinela Corrompida blindada, com núcleo emissivo e movimento de flutuação.
- HUD com painéis, barras e botões em tema gótico.

## Executar

1. Baixe o artefato `VAMPIRE-playtest-0.3.0-<commit>` na execução bem-sucedida do workflow **Playtest Build**.
2. Extraia o ZIP para uma pasta local, por exemplo `C:\\Games\\VAMPIRE-Visual-Alpha\\`.
3. Execute `VAMPIRE-DARK-WORLD-0.3.0-visual-alpha.1-Windows-x86_64.exe`.
4. Consulte `BUILD-INFO.txt` e valide o executável com `SHA256SUMS.txt`.

O pacote não é assinado digitalmente; o Windows pode exibir um alerta SmartScreen/reputação. Não execute arquivos cuja origem ou integridade você não tenha verificado.

## Controles

| Tecla/ação | Função |
|---|---|
| W / A / S / D | Movimentar |
| Espaço | Pular |
| V | Alternar entre isométrica e primeira pessoa |
| Enter | Avançar após concluir uma missão |
| 1 | Selecionar Humano |
| 2 | Selecionar Vampiro |
| 3 | Selecionar Lobisomem |
| F | Ataque básico |
| Q | Habilidade da classe atual |
| C | Abrir/fechar ficha |
| F5 | Salvar personagem |
| F9 | Carregar personagem |
| Mouse | Olhar ao redor na primeira pessoa |
| Clique esquerdo | Capturar o cursor na primeira pessoa |
| Esc | Liberar o cursor |

Trocar de câmera mantém a mesma entidade e os mesmos dados. A troca de classe continua sendo um atalho de avaliação, não uma mecânica final. A Ruptura Feral altera a apresentação do Lobisomem enquanto o estado está ativo.

## Roteiro de avaliação visual

1. Comece na Cidade Velha e observe a catedral, torres, rosácea e portão.
2. Percorra o corredor principal e observe os lampiões, poças, fonte, casas e cemitério.
3. Use V para alternar as duas câmeras; confirme as mãos/armas de primeira pessoa.
4. Selecione Humano, Vampiro e Lobisomem e compare roupas, rosto, detalhes e equipamento.
5. Como Lobisomem, use Q perto de um inimigo e observe a apresentação feral.
6. Derrote os inimigos, conclua a missão, avance com Enter e confirme que progressão e salvamento continuam funcionais.

## Limitações conhecidas — ler antes de avaliar

- Esta é uma reconstrução procedural de primeira passagem em Godot, não um conjunto final de modelos esculturados produzidos por artistas.
- Os personagens são composições de malhas procedurais e não possuem ainda rigs artísticos, animações esqueléticas, roupas simuladas ou captura de movimento.
- A área gótica recebeu o maior investimento visual. As outras quatro regiões continuam em estágio de greybox/ambientação inicial e ainda não alcançam a mesma densidade.
- Os mapas ainda não são arte final. Não há narrativa interativa, diálogos, NPCs amistosos, inventário, equipamentos funcionais, crafting ou áudio final.
- A ficha continua sendo um painel de status, não o criador completo no formato Storyteller.
- As habilidades e inimigos usam parâmetros de protótipo; chefes ainda não possuem padrões de combate exclusivos.
- Não há multiplayer de gameplay de produção, contas, autenticação, matchmaking, reconexão ou persistência online.
- O executável ainda não foi homologado graficamente em hardware físico. Testes automatizados headless não substituem uma sessão interativa com mouse e teclado.
- Não há benchmark Mobile versus Compatibility nem requisitos mínimos de GPU/CPU/RAM homologados.

## Integridade e feedback

Em PowerShell, calcule o SHA-256 do executável:

```powershell
Get-FileHash .\\VAMPIRE-DARK-WORLD-0.3.0-visual-alpha.1-Windows-x86_64.exe -Algorithm SHA256
```

Compare com a entrada correspondente em `SHA256SUMS.txt`.

Ao reportar problemas, inclua a versão e SHA de `BUILD-INFO.txt`, resolução, CPU, GPU, RAM, classe, câmera, passos para reproduzir e resultado observado.

## Aviso de distribuição

Build experimental, sem assinatura, sem homologação de hardware e destinada a avaliação técnica. Os avisos MIT/copyright da Godot acompanham o pacote. Direitos de marcas, cenários e elementos de terceiros continuam sujeitos a avaliação antes de distribuição.
