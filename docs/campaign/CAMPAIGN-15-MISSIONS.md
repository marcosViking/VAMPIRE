# Campanha dos cinco territórios — especificação e protótipo legado

> **Estado:** o catálogo narrativo e a estrutura de cinco capítulos/quinze missões continuam válidos. A implementação de mapas e testes citada neste documento foi feita em Godot 4.8 e ainda não foi portada para Unreal Engine 5.9. Não tratar os mapas Godot como conteúdo executável do cliente oficial.

## Estrutura

A campanha principal tem **cinco capítulos, cinco regiões e quinze missões**. Cada região contém duas missões de combate crescente e um confronto de chefe. A progressão é linear nesta primeira implementação; o jogador preserva classe, personagem, experiência e perspectivas de câmera ao atravessar as regiões.

A história, os nomes, os personagens e os locais desta proposta são conteúdo original do projeto. As referências editoriais registradas no repositório não concedem licença, associação ou autorização sobre propriedade intelectual de terceiros.

## Premissa

Uma ruptura chamada **Véu** conecta cinco territórios. Uma força conhecida como **Conclave do Eclipse** procura alimentar a ruptura com fragmentos de memória e energia vital. Cada região mantém um fragmento sob a guarda de uma entidade. Ao vencer os guardiões, o jogador descobre que as cinco ocorrências fazem parte de um único mecanismo: o **Coração de Cinza**.

Nesta primeira implementação, a narrativa é apresentada por briefings curtos de missão. Diálogos ramificados, NPCs, cenas cinematográficas, escolhas persistentes e consequências narrativas ainda não estão implementados.

## Capítulos e missões

### Capítulo I — As Cinzas da Catedral
**Região:** Cidade Velha de Santa Bruma. Ruelas de pedra, guildas antigas e uma catedral que domina o horizonte.

1. **Ecos no Campanário** — Derrote três Vigias da Sé que bloqueiam o acesso ao campanário.
2. **O Pátio dos Juramentos** — Elimine quatro Guardiões do Claustro e recupere o pátio.
3. **A Última Badalada** — Chefe: Carrasco do Sino. Um inimigo de grande resistência protege o primeiro fragmento.

### Capítulo II — A Cidade que Não Dorme
**Região:** Distrito Neon de Vesper. Arranha-céus, estruturas de transporte e sinalização elétrica.

4. **Neon sem Pulso** — Derrote quatro Sentinelas de Neon que controlam os painéis da avenida.
5. **Linha Morta** — Elimine cinco Agentes da Linha Morta na área da estação subterrânea.
6. **O Farol de Vidro** — Chefe: Vigia do Farol. Uma entidade protege o segundo fragmento no alto da torre.

### Capítulo III — O Bairro das Portas Fechadas
**Região:** Jardins de Cinza. Casas, jardins abandonados e uma árvore antiga no coração do bairro.

7. **Janelas que Observam** — Afaste quatro Vultos do Jardim da rua principal.
8. **O Quarteirão Silencioso** — Derrote cinco Guardiões das Raízes próximos ao jardim central.
9. **A Casa sob as Raízes** — Chefe: Matriarca das Raízes. A entidade protege o terceiro fragmento sob a casa mais antiga.

### Capítulo IV — A Forja dos Condenados
**Região:** Complexo Ferro-Negro. Galpões, caldeiras e linhas de produção automatizadas.

10. **Caldeiras em Vigília** — Elimine quatro Vigias da Caldeira e retome a área.
11. **Esteira dos Condenados** — Derrote seis Executores de Ferro que guardam a linha de produção.
12. **O Forno que Respira** — Chefe: Mestre da Fornalha. A entidade controla o quarto fragmento.

### Capítulo V — O Coração de Cinza
**Região:** Território do Véu. Um território sobrenatural de geometria impossível, monólitos e rupturas luminosas.

13. **A Margem do Véu** — Derrote cinco Guardiões do Véu e abra a fronteira.
14. **O Labirinto Invertido** — Supere seis Arautos do Labirinto na última linha de defesa.
15. **O Coração de Cinza** — Chefe final: Coração de Cinza. Derrote a entidade que sustenta as cinco rupturas.

## Regras de progressão

- Uma missão só é marcada como concluída quando todos os seus alvos forem derrotados.
- O jogador recebe XP individual por inimigo e um bônus ao concluir a missão.
- O próximo estágio só começa mediante ENTER; não há avanço automático após o último inimigo.
- A campanha persiste em user://saves/campaign.cfg, separada do save do personagem.
- O arquivo de campanha possui schema próprio e validação de IDs, índice, sequência concluída e estado final.
- O jogador mantém classe, personagem, nível e XP ao trocar de missão; o cenário e os inimigos são reconstruídos.
- A última missão encerra a campanha; não existe índice válido após a missão 15.

## Implementação desta entrega

- Catálogo de dados com cinco regiões e quinze missões.
- Cinco cenários 3D greybox procedurais com landmarks, estruturas, paletas e colisões.
- Encontros variáveis de três a seis inimigos e um inimigo-chefe por capítulo.
- Escalonamento de vida, dano, recompensa de XP e escala visual por encontro.
- Controle de campanha, conclusão idempotente, progressão sequencial e save/load separado.
- HUD com região, capítulo, missão, objetivos, alvos restantes e instrução para avançar.
- **Histórico legado:** testes Godot headless validavam catálogo, integridade, progressão, save/load, rejeição de schema e geração dos cinco mapas. Na migração Unreal, esses contratos precisam ser reimplementados/testados em Data Assets e Automation Tests.

## Limites conhecidos

Esta entrega fornece uma campanha jogável em greybox com loop de combate de eliminação. Os cinco territórios têm composição espacial e paletas distintas, porém ainda usam geometria procedural temporária. Não há ainda arte final, texturas PBR, malhas de produção, navegação avançada, missões de investigação/interação, NPCs, diálogos, cinematics, puzzles, áudio, dublagem, chefes com padrões exclusivos ou escolhas narrativas. Cada chefe usa a base de IA de sentinela com atributos escalonados; não deve ser descrito como comportamento de chefe final exclusivo.

O modo permanece single-player local. O harness ENet da versão anterior não foi convertido em servidor multiplayer de gameplay.


## Estado na engine oficial

- [x] Catálogo narrativo de cinco capítulos/quinze missões preservado como especificação.
- [ ] Criar Data Assets para capítulos, regiões, missões e encontros no Unreal Engine 5.9.
- [ ] Portar objetivos, progressão, recompensas e persistência da campanha.
- [ ] Criar mapas Unreal e navegação da campanha.
- [ ] Executar testes de integração no runtime Unreal.

A pasta `game/` contém o protótipo Godot legado; não representa mapas da versão Unreal.