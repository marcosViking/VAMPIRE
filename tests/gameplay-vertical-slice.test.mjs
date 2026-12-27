import test from "node:test";
import assert from "node:assert/strict";
import { access, readFile } from "node:fs/promises";

const exists = async (path) => {
  try { await access(path); return true; }
  catch { return false; }
};
const read = (path) => readFile(path, "utf8");

test("vertical slice has dedicated profile, persistence, enemy and scene modules", async () => {
  for (const path of [
    "game/scripts/character_profile.gd",
    "game/scripts/save_system.gd",
    "game/scripts/enemy_controller.gd",
    "game/scenes/enemy.tscn",
    "game/tests/gameplay_vertical_slice_test.gd"
  ]) {
    assert.equal(await exists(path), true, `módulo ausente: ${path}`);
  }
});

test("player owns shared health, resource, combat, class abilities, progression and save/load", async () => {
  const controller = await read("game/scripts/player_controller.gd");
  for (const contract of [
    /take_damage\(/,
    /attack_nearby\(/,
    /activate_class_ability\(/,
    /gain_experience\(/,
    /save_character\(/,
    /load_character\(/,
    /set_character_name\(/,
    /_get_melee_damage\(/,
    /character_name/,
    /health_changed/,
    /resource_changed/,
    /experience_changed/
  ]) assert.match(controller, contract);
  assert.match(controller, /CLASS_HUMAN/);
  assert.match(controller, /CLASS_VAMPIRE/);
  assert.match(controller, /CLASS_WEREWOLF/);
  const save = await read("game/scripts/save_system.gd");
  assert.match(save, /display_name/);
  assert.match(save, /SAVE_VERSION: int = 2/);
  assert.match(save, /func _is_number\(/);
  assert.match(save, /_is_number\(health_value\)/);
  assert.match(save, /_is_number\(resource_value\)/);
  const main = await read("game/scripts/main.gd");
  assert.match(main, /_name_input\.text = String\(_player\.get\("character_name"\)\)/);
});

test("each class exposes a distinct original active ability and resource", async () => {
  const profile = await read("game/scripts/character_profile.gd");
  const controller = await read("game/scripts/player_controller.gd");
  for (const term of [/Disparo Tático/, /Toque Predatório/, /Ruptura Feral/]) {
    assert.match(profile, term);
  }
  assert.match(controller, /is_feral_form/);
  const meleeCalculation = controller.slice(controller.indexOf("func _get_melee_damage"), controller.indexOf("func get_character_sheet"));
  assert.match(meleeCalculation, /feral_damage_multiplier/);
  assert.match(controller, /var damage: float = _get_melee_damage\(\)/);
  assert.match(profile, /Foco/);
  assert.match(profile, /Sangue/);
  assert.match(profile, /Fúria/);
});

test("enemy AI chases, attacks, dies idempotently and rewards XP once", async () => {
  const enemy = await read("game/scripts/enemy_controller.gd");
  for (const contract of [/take_damage\(/, /died/, /attack_range/, /chase_speed/, /is_dead/, /gain_experience/]) {
    assert.match(enemy, contract);
  }
});

test("vertical slice has mission HUD, character sheet, and local objective progress", async () => {
  const main = await read("game/scripts/main.gd");
  for (const contract of [/inimigos restantes/i, /character_sheet/, /health_bar/, /resource_bar/, /experience_bar/, /mission_completed/, /save_character/, /load_character/]) {
    assert.match(main, contract);
  }
});

test("Godot gameplay integration smoke is executed in both verification workflows", async () => {
  const ci = await read(".github/workflows/ci.yml");
  const build = await read(".github/workflows/playtest-build.yml");
  assert.match(ci, /gameplay_vertical_slice_test\.gd/);
  assert.match(build, /gameplay_vertical_slice_test\.gd/);
});

test("Playtest 0.2.0 docs describe implemented scope and external gates honestly", async () => {
  const guide = await read("docs/playtesting/PLAYTEST-0.2.0.md");
  const roadmap = await read("docs/production/roadmap.md");
  assert.match(guide, /0\.2\.0-playtest\.1/);
  assert.match(guide, /combate/i);
  assert.match(guide, /salvamento/i);
  assert.match(guide, /não.*multiplayer de produção/i);
  assert.match(roadmap, /Fatia vertical Godot 0[.]2[.]0.*protótipo Godot legado/i);
});



test("class switch documentation and gameplay regression checks stay aligned", async () => {
  const guide = await read("docs/playtesting/PLAYTEST-0.2.0.md");
  const gameReadme = await read("game/README.md");
  const gameplay = await read("game/tests/gameplay_vertical_slice_test.gd");
  assert.match(guide, /preserva a proporção atual de vida e recurso/i);
  assert.doesNotMatch(guide, /restaura vida\/recurso/i);
  assert.match(gameReadme, /mantém os cooldowns ativos/i);
  assert.doesNotMatch(gameReadme, /restaura vida\/recurso/i);
  assert.match(gameplay, /String\.chr\(133\)/);
  assert.match(gameplay, /dano da ficha deve corresponder ao dano real/i);
  assert.match(gameplay, /MAIN_SCENE/);
  assert.match(gameplay, /MISSÃO CONCLUÍDA/);
  assert.match(gameplay, /25 XP por alvo e 50 XP de conclusão/);
  assert.doesNotMatch(gameplay, /create_timer\(/);
});
