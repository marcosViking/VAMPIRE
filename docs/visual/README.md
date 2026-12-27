# Direção visual — VAMPIRE: DARK WORLD

**Engine oficial:** Unreal Engine 5.9, conforme ADR-0001.

## Objetivo

Produzir um RPG de ação e horror gótico 3D com ambientes de alta fidelidade, personagens reconhecíveis, animações convincentes e leitura de combate consistente nas câmeras isométrica e em primeira pessoa.

A direção visual não será resolvida com primitivas geradas em runtime. O pipeline oficial será composto por assets originais/licenciados, kit modular, materiais PBR, iluminação narrativa, animações, Niagara e composição manual.

## Pipeline

1. **Pré-produção:** referências próprias, escala, paleta, linguagem arquitetônica e folha de estilo.
2. **Blockout:** volumes e navegação em Unreal, somente para validar escala e fluxo.
3. **Assets:** kit modular gótico, peças de arquitetura, props, personagens, roupas e inimigos.
4. **Materiais:** materiais mestres/instâncias PBR, decals, variações de desgaste e umidade.
5. **Iluminação:** Lumen onde suportado; perfis e fallback para outras GPUs.
6. **Geometria:** Nanite para meshes compatíveis; LODs e meshes convencionais quando necessário.
7. **Ambiente:** PCG para distribuição secundária; pontos focais compostos manualmente.
8. **Personagens:** Skeletal Mesh, Skeleton, Animation Blueprint, Control Rig, IK/Retarget e meshes modulares.
9. **Efeitos:** Niagara com intensidade e acessibilidade configuráveis.
10. **Revisão:** captura do runtime Unreal, avaliação artística e benchmark.

## Regiões da campanha

A campanha mantém cinco territórios planejados: Cidade Velha de Santa Bruma, Distrito Neon de Vesper, Jardins de Cinza, Complexo Ferro-Negro e Território do Véu. A arquitetura de dados e os conteúdos narrativos existentes continuam sendo referência para a migração. Os mapas Godot atuais são greybox/procedurais e ainda não foram portados como mapas Unreal.

## Personagens e câmeras

As três classes são Humano, Vampiro e Lobisomem. A mesma entidade lógica e ficha sustentam as duas câmeras. A câmera em primeira pessoa pode ter braços/itens de apresentação próprios, mas não cria personagem, inventário ou estado paralelo.

## Estado de produção

- [x] Direção visual Unreal 5.9 definida.
- [x] Estrutura inicial de projeto e C++ criada.
- [x] Câmeras e núcleo inicial de gameplay implementados em código C++.
- [ ] Projeto aberto e compilado no Unreal Editor 5.9.
- [ ] Mapa Unreal de Santa Bruma com kit modular e materiais artísticos.
- [ ] Modelos esqueléticos, rigs, animações e VFX de produção.
- [ ] Captura do runtime aprovada pela direção de arte.
- [ ] Benchmark no hardware mínimo.

O protótipo Godot 4.8 em `game/` é legado e permanece apenas como referência temporária; veja `docs/production/UNREAL-MIGRATION-PLAN.md`.
