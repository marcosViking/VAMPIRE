# VAMPIRE — DARK WORLD | Playtest 0.2.0

**Versão:** `0.2.0-playtest.1`  
**Engine:** Godot 4.8.0  
**Plataformas dos pacotes:** Windows 10/11 x86_64 (cliente) e Linux x86_64 (smoke server)  
**Estado:** build experimental de depuração; não assinada e sem homologação de hardware.

## O que está sendo testado

Esta versão contém uma primeira fatia vertical single-player numa arena noturna compacta:
- um personagem lógico com câmera isométrica e primeira pessoa;
- seleção de Humano, Vampiro e Lobisomem, cada um com perfil/atributos e recurso próprios;
- ataque básico corpo a corpo;
- uma habilidade original por classe;
- três Sentinelas Corrompidas com perseguição, ataque e pontos de vida;
- missão local de eliminação, XP e evolução de nível;
- HUD com vida, recurso, XP, objetivo e ficha do personagem;
- salvamento e carregamento local.

Não é uma versão completa do RPG nem um teste de multiplayer de produção.

## Instalação

1. Baixe o artefato `VAMPIRE-playtest-0.2.0-<commit>` na seção **Artifacts** da execução bem-sucedida do workflow Playtest Build. Esse ZIP contém o cliente Windows.
2. Extraia o ZIP para uma pasta local, por exemplo `C:\Games\VAMPIRE-Playtest\`.
3. Execute `VAMPIRE-DARK-WORLD-0.2.0-playtest.1-Windows-x86_64.exe`.
4. Consulte `BUILD-INFO.txt` e valide o executável com `SHA256SUMS.txt`.

A execução também publica `VAMPIRE-server-playtest-0.2.0-<commit>`, que contém um binário Linux x86_64 para validar o bootstrap ENet headless. Esse executável é um **harness de transporte para testes**, não um servidor público do jogo.

A CI executa o binário Windows exportado em um runner Windows limpo, verifica o manifesto e os checksums e roda smoke headless de câmera, gameplay e boot. Isso não substitui inspeção gráfica, controles com mouse/teclado em sessão interativa ou homologação no hardware final. O binário não é assinado digitalmente; o Windows pode exibir um alerta SmartScreen/reputação. Não execute arquivos cuja origem ou integridade você não tenha verificado.

## Controles

| Tecla/ação | Função |
|---|---|
| W / A / S / D | Movimentar |
| Espaço | Pular |
| V | Alternar entre isométrica e primeira pessoa |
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

Trocar a câmera não cria outro personagem. A troca de classe é apenas um atalho de avaliação: preserva a proporção atual de vida e recurso, mantém os cooldowns ativos e conserva nível/XP. Não deve ser interpretada como mecânica final de troca de classe.

## Habilidades das classes

- **Humano — Disparo Tático:** escolhe o inimigo elegível mais próximo no alcance, aplica dano de precisão e consome Foco.
- **Vampiro — Toque Predatório:** atinge um inimigo próximo, consome Sangue e recupera parte da vida.
- **Lobisomem — Ruptura Feral:** causa dano em área, consome Fúria e ativa um estado feral temporário de gameplay que aumenta velocidade e dano corpo a corpo. Nesta build, o modelo não muda visualmente; transformação, animações e VFX finais ainda não foram implementados.

Os valores atuais são parâmetros iniciais de teste, não balanceamento final.

## Roteiro de teste

1. Comece como Humano e observe os indicadores de vida, Foco e objetivo.
2. Aproxime-se de uma Sentinela; pressione F para atacar.
3. Pressione Q para usar Disparo Tático. Observe o consumo de Foco.
4. Alterne para Vampiro com 2. Reduza a vida recebendo ataques e use Toque Predatório para verificar a cura.
5. Alterne para Lobisomem com 3; reúna inimigos próximos e use Ruptura Feral para conferir o dano em área e os bônus temporários de movimento/ataque. A silhueta não se transforma visualmente nesta build.
6. Derrote os três inimigos e confirme a conclusão da missão e a recompensa de XP.
7. Pressione C para conferir atributos, nível, recurso e habilidade na ficha.
8. Pressione F5, feche o jogo e abra novamente. Pressione F9 para restaurar o último salvamento.

## Persistência

O arquivo local fica em `user://saves/character.cfg`. O formato contém versão de esquema, classe, nível, XP, vida, recurso e posição. O carregador rejeita esquema desconhecido, classes inválidas, valores fora dos limites e coordenadas não finitas. O save é local e não sincroniza entre computadores.

## Limitações conhecidas

- Uma única arena de teste e uma missão curta; os cinco mapas planejados não estão implementados.
- As representações de classe e sentinela são meshes procedurais temporárias; o corpo usa apenas balanço procedural de braços/pernas, sem Skeleton3D, rigs, animação esquelética, roupas ou VFX finais.
- O Disparo Tático seleciona automaticamente o alvo mais próximo; não existe arma 3D, projétil ou mira final.
- O combate ainda não inclui esquiva, bloqueio, dano por tipo, estados complexos, chefes ou equilíbrio final.
- A ficha é um painel de status funcional; não é ainda o criador completo de personagem no formato Storyteller.
- Não há inventário, equipamentos, crafting, diálogo, missões narrativas, NPCs amistosos, áudio ou dublagem.
- IA é comportamento básico de perseguição e ataque direto; não há navegação avançada, percepção, memória ou tática.
- Save/load é local e não inclui migração de versões antigas além da rejeição segura de schema incompatível.
- O pacote Linux inicia um harness ENet headless e valida a conexão de dois clientes e a réplica de duas sequências autoritativas; não contém movimento de personagem em rede, combate sincronizado, contas, autenticação, matchmaking, reconexão, persistência online ou multiplayer de produção.
- Não há benchmark Mobile versus Compatibility nem requisitos mínimos de GPU/CPU/RAM homologados em hardware físico.

## Pacote Linux — servidor de smoke

O segundo artefato `VAMPIRE-server-playtest-0.2.0-<commit>` contém o executável `VAMPIRE-DARK-WORLD-0.2.0-playtest.1-Dedicated-Server-Linux.x86_64`, a licença e o manifesto de integridade. Para executar manualmente:

```bash
chmod +x ./VAMPIRE-DARK-WORLD-0.2.0-playtest.1-Dedicated-Server-Linux.x86_64
./VAMPIRE-DARK-WORLD-0.2.0-playtest.1-Dedicated-Server-Linux.x86_64 --headless -- --port=24817
```

O binário escuta somente em `127.0.0.1` (loopback) e expõe somente o harness de teste de transporte. Ele não aceita conexões remotas e não deve ser modificado para escutar em interfaces públicas; não é servidor de jogo de produção. Para encerrar, use Ctrl+C.

## Feedback

Abra uma Issue com:
- versão e SHA registrados em `BUILD-INFO.txt`;
- edição/build do Windows, CPU, GPU e RAM;
- câmera, classe e habilidade testadas;
- passos exatos para reproduzir;
- resultado esperado e observado;
- captura de tela/vídeo quando útil.

Não envie credenciais, dados pessoais, saves privados ou arquivos de terceiros. Falhas de segurança devem ser reportadas conforme `SECURITY.md`, não em Issue pública.

## Integridade

Em PowerShell, valide o executável:

```powershell
Get-FileHash .\VAMPIRE-DARK-WORLD-0.2.0-playtest.1-Windows-x86_64.exe -Algorithm SHA256
```

Compare com a linha correspondente em `SHA256SUMS.txt`.

## Aviso de distribuição

Build de debug, sem assinatura, sem homologação de hardware e destinada a avaliação técnica. Os avisos MIT/copyright da Godot acompanham o pacote; isso não autoriza nomes, cenários, marcas ou outros elementos de terceiros. Consulte `THIRD-PARTY-NOTICES.md`.
