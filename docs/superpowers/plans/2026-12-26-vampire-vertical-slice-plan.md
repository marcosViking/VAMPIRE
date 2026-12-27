# Vertical Slice 0.2.0 Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Construir a primeira fatia vertical single-player jogável do VAMPIRE, preservando o personagem lógico único e as duas câmeras, com classes, combate, IA, missão, progressão, HUD e save/load.

**Architecture:** Perfil e save ficam em módulos tipados, inimigos têm cena/controlador próprios, e o Player coordena combate/recursos sem delegar autoridade a cliente de rede. Main compõe a arena e a missão; UI apenas apresenta estado emitido pelo jogo. O CI headless verifica integrações reais.

**Tech Stack:** Godot Engine 4.8.0, GDScript tipado, Node.js 22, node:test, GitHub Actions.

**Spec:** `docs/superpowers/specs/2026-12-26-vampire-vertical-slice-design.md`

## Global Constraints

- Engine: Godot 4.8.0, project version pinned in `game/.godot-version`.
- Runtime: GDScript tipado, sem dependências externas adicionais.
- Preserve a single CharacterBody3D for both camera modes.
- Original content only; V5 is internal reference only for Vampires; Human/Werewolf systems remain original.
- Keep `release/playtest-0.1.0`, PRs #1–#3 and `main` unchanged.
- No production multiplayer, public release, or hardware benchmark claims without evidence.
- No copyrighted third-party assets or unlicensed game-world elements.

## Review Focus

- Damage/cooldown/resource values cannot become negative, and targets cannot be rewarded twice.
- Player death disables further attacks and input-driven ability actions.
- Class switches reinitialize the class profile consistently without creating duplicate player nodes.
- Save file schema is versioned and rejects malformed/out-of-range values.
- Enemy target references remain valid during death/freeing; enemy AI stops when no living player exists.
- Both cameras share the same position, health, class, XP, and inventory-free scope state.
- Headless tests must not rely on real timers, mouse capture, random damage, or a rendered GPU.

## File Map

- Create `game/scripts/character_profile.gd`: class defaults, labels, base attributes.
- Create `game/scripts/save_system.gd`: versioned ConfigFile persistence and validation.
- Create `game/scripts/enemy_controller.gd`: enemy health, AI and attack.
- Create `game/scenes/enemy.tscn`: enemy body/collision/visual.
- Create `game/tests/gameplay_vertical_slice_test.gd`: gameplay integration smoke.
- Modify `game/scripts/player_controller.gd`: profile, health/resource, melee, class abilities, XP/level, save/load, input and signals.
- Modify `game/scripts/main.gd`: spawn encounter, mission progress, health/resource/XP HUD and character sheet.
- Modify `game/tests/dual_camera_smoke_test.gd`: ensure camera and character state remain shared after gameplay wiring.
- Modify `.github/workflows/ci.yml`: execute gameplay headless smoke after existing camera smoke.
- Modify `.github/workflows/playtest-build.yml`: run gameplay test and package 0.2.0 on this branch/PR.
- Modify `scripts/validate-repository.mjs`, `tests/project-state.test.mjs`, `tests/playtest-release.test.mjs`: enforce new contracts and release scope.
- Modify `docs/production/roadmap.md`, `docs/production/PR-003.md`, `docs/playtesting/PLAYTEST-0.2.0.md`, `game/README.md`, root `README.md`.

---

## Task 1 — Regression contract (RED)

- [x] Add `tests/gameplay-vertical-slice.test.mjs` asserting required modules/scenes, key methods, class skill names, save schema, objective/HUD and CI invocation.
- [x] Add `game/tests/gameplay_vertical_slice_test.gd` asserting actual class defaults, melee damage, Human ranged ability, Vampire heal/ability cost, Werewolf AoE/feral state, enemy death/XP, and save/load.
- [x] Add gameplay test invocation to CI workflows.
- [x] Run `npm test` and confirm expected failures (RED) were caused by absent gameplay modules/contracts.

## Task 2 — Class profile and save system

- [x] Implement typed class defaults and derived attributes in `character_profile.gd`.
- [x] Implement versioned ConfigFile save/load, directory creation and payload/range validation in `save_system.gd`.
- [x] Run Node and Godot integration tests; invalid class/schema and out-of-range save data are rejected.

## Task 3 — Enemy controller and scene

- [x] Implement procedural enemy mesh, collision, group membership, pursuit, attack cooldown and death signal.
- [x] Ensure damage is finite/positive, death is idempotent, and XP is granted exactly once to the attacker.
- [x] Add one enemy scene and deterministic headless assertions for damage/death/reward (CI pending).

## Task 4 — Player combat and class skills

- [x] Add health/resource state, class profile, regen, cooldown and death state to the existing Player.
- [x] Implement front-cone melee attack with cooldown and damage.
- [x] Implement Human Disparo Tático, Vampire Toque Predatório, Werewolf Ruptura Feral and temporary damage buff.
- [x] Implement XP/level thresholds and clamp health/resources on level-up.
- [x] Test insufficient resources, cooldown, invalid class, no target, dead player and no double rewards in full regression CI.

## Task 5 — Mission, HUD and character sheet

- [x] Spawn three sentinels and make their deaths update mission state.
- [x] Display HP, class resource, level/XP, enemies remaining and ability feedback.
- [x] Add a toggleable character sheet with class name, attributes, derived stats and resource.
- [x] Add key mappings for F attack, Q ability, C sheet, F5 save, F9 load and keep existing V/1/2/3 controls.
- [x] Verify HUD bars/status/ficha read actual gameplay state, the mission completes with the exact XP reward, and camera modes share the same player.

## Task 6 — CI, documentation and Playtest 0.2.0

- [x] Update repository validator and Node tests for new assets/scripts.
- [x] Update project docs with implemented scope and explicit remaining external/production gates.
- [x] Add Playtest 0.2.0 guide and set project version to `0.2.0-playtest.1`.
- [x] Update build script/pipeline to make version configurable and export 0.2.0 ZIP from this branch.
- [x] Run CI: validation, 32 Node tests, Godot import, camera/gait smoke, gameplay/AI/HUD/mission/save regressions, boot and two-client ENet.
- [x] Run the exported Windows executable on a native Windows runner: checksum/provenance verification, exported camera test, exported gameplay test and main-scene boot.
- [x] Verify both uploaded packages locally against their embedded SHA-256 manifests and confirm that both manifests share commit `a1434bc9e6e13adc347e80ee9316c7d70398a837` and tree `a6e01c8cc1b97a6b500ffe2e7cbf94542de1e427`.
- [x] Inspect both package contents, Windows PE32+ x86-64 and Linux ELF x86-64, both embedded SHA256SUMS manifests, and both BUILD-INFO commit values.
- [x] Update this plan with verified evidence and leave PR Draft; do not merge.

## Completion gates

- CI green on exact final commit SHA.
- Playtest ZIP artifact available with guide and notices.
- PR diff and checks independently reviewed.
- Hardware/manual test, benchmark, rights review, final assets, and production multiplayer remain open until evidence exists.


## Execução — estado após auditoria técnica

- A primeira fatia vertical single-player foi implementada na branch `feat/vertical-slice-0.2.0`.
- A auditoria regressiva corrigiu troca de classe que restaurava recursos, cooldowns apagados, divergência entre dano exibido e aplicado, limite de XP no nível 99, validação numérica/Unicode do save e sincronização do nome na interface.
- O teste Godot agora cobre perseguição/ataque da Sentinela, combate por classe, cooldown, progressão, dano da ficha, persistência, HUD, ficha, missão e recompensa.
- A CI verifica o cliente exportado no runner Windows e o servidor de smoke Linux com dois clientes ENet. Os checks e artefatos atuais devem ser consultados na [PR #4](https://github.com/marcosViking/VAMPIRE/pull/4), vinculados ao HEAD corrente.
- Os manifestos registram o commit de build, o commit de origem e o tree SHA. A validação final precisa permanecer associada ao mesmo HEAD e aos artefatos daquela execução.
- PR #4 continua Draft e aberta; nenhuma PR foi mesclada.
- Continuam pendentes: teste manual no Windows/hardware final, inspeção visual e de controles, benchmark, revisão independente, direitos de terceiros, assets finais e multiplayer de produção.
