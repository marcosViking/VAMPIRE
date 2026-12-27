> **ARQUIVO HISTÓRICO — Godot 4.8.** Esta fatia vertical pertence ao protótipo legado. As mecânicas descritas são referência para a migração, não prova de paridade no cliente oficial Unreal Engine 5.9.

# VAMPIRE — DARK WORLD | Playtest 0.2.0

**Versão:** `0.2.0-playtest.1`  
**Engine:** Godot 4.8.0  
**Plataformas dos pacotes:** Windows 10/11 x86_64 (cliente) e Linux x86_64 (smoke server)  
**Estado:** build experimental de depuração; não assinada e sem homologação de hardware.

## O que está sendo testado

Esta versão evolui a fatia vertical single-player para uma campanha linear de cinco capítulos, cinco regiões greybox e quinze missões. Os cinco mapas são gerados proceduralmente; cada capítulo termina com um confronto de chefe baseado no arquétipo de Sentinela escalonado:
- um personagem lógico com câmera isométrica e primeira pessoa;
- seleção de Humano, Vampiro e Lobisomem, cada um com perfil/atributos e recurso próprios;
- ataque básico corpo a corpo;
- uma habilidade original por classe;
- encontros com três a seis inimigos por missão e um chefe por capítulo;
- objetivos de eliminação, XP por alvo, recompensa por conclusão e avanço manual entre missões;
- salvamento de campanha separado do arquivo do personagem;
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

Trocar a câmera não cria outro personagem. A troca de classe é apenas um atalho de avaliação: preserva a proporção atual de vida e recurso, mantém os cooldowns ativos e conserva nível/XP. Não deve ser interpretada como mecânica final de troca de classe.

## Habilidades das classes

- **Humano — Disparo Tático:** escolhe o inimigo elegível mais próximo no alcance, aplica dano de precisão e consome Foco.
- **Vampiro — Toque Predatório:** atinge um inimigo próximo, consome Sangue e recupera parte da vida.
- **Lobisomem — Ruptura Feral:** causa dano em área, consome Fúria e ativa um estado feral temporário de gameplay que aumenta velocidade e dano corpo a corpo. Nesta build, o modelo não muda visualmente; transformação, animações e VFX finais ainda não foram implementados.

Os valores atuais são parâmetros iniciais de teste, não balanceamento final.

## Roteiro de teste

1. Comece como Humano e observe vida, Foco, capítulo e objetivo.
2. Aproxime-se de um inimigo, pressione F para atacar e Q para Disparo Tático.
3. Derrote os três Vigias da Sé e confirme a recompensa e a indicação para avançar.
4. Pressione ENTER para avançar para O Pátio dos Juramentos; confirme a troca do cenário e o novo grupo de quatro guardiões.
5. Alterne para Vampiro com 2 e Lobisomem com 3; teste Toque Predatório e Ruptura Feral. A silhueta do Lobisomem não se transforma visualmente nesta build.
6. Avance entre as quinze missões. Chefes usam a IA base de Sentinela com atributos escalonados.
7. Pressione C para conferir ficha, nível, recurso e habilidade.
8. Pressione F5 para salvar o personagem; a campanha é salva automaticamente após cada missão. Reinicie e use F9 para restaurar o personagem.

## Persistência

O arquivo do personagem fica em `user://saves/character.cfg`. O formato contém versão de esquema, classe, nível, XP, vida, recurso e posição. O carregador rejeita esquema desconhecido, classes inválidas, valores fora dos limites e coordenadas não finitas. A campanha fica em `user://saves/campaign.cfg`, com schema e validação próprios. Ambos são locais e não sincronizam entre computadores.

## Limitações conhecidas

- Cinco regiões greybox e quinze missões estão implementadas; ainda não são mapas de arte final e os objetivos são encontros de eliminação.
- As representações de classe e sentinela são meshes procedurais temporárias; o corpo usa apenas balanço procedural de braços/pernas, sem Skeleton3D, rigs, animação esquelética, roupas ou VFX finais.
- O Disparo Tático seleciona automaticamente o alvo mais próximo; não existe arma 3D, projétil ou mira final.
- O combate ainda não inclui esquiva, bloqueio, dano por tipo, estados complexos ou equilíbrio final. Os chefes atuais são variantes escalonadas da Sentinela, sem padrões exclusivos.
- A ficha é um painel de status funcional; não é ainda o criador completo de personagem no formato Storyteller.
- Não há inventário, equipamentos, crafting, diálogo, missões narrativas, NPCs amistosos, áudio ou dublagem.
- IA é comportamento básico de perseguição e ataque direto; não há navegação avançada, percepção, memória ou tática.
- Save/load é local e não inclui migração de versões antigas além da rejeição segura de schema incompatível.
- O pacote Linux inicia um harness ENet headless e valida a conexão de dois clientes e a réplica de duas sequências autoritativas; não contém movimento de personagem em rede, combate sincronizado, contas, autenticação, matchmaking, reconexão, persistência online ou multiplayer de produção.
- Não há benchmark Mobile versus Compatibility nem requisitos mínimos de GPU/CPU/RAM homologados em hardware físico.

## Limites da campanha

A progressão é linear e não possui diálogos ramificados, NPCs de missão, investigação, puzzles, cinematics ou escolhas narrativas. Os cinco mapas usam geometria procedural temporária com identidade visual de greybox. Arte final, texturas PBR, animações exclusivas dos chefes, VFX e áudio ainda não estão implementados.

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
