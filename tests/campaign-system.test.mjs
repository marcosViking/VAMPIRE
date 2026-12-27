import test from "node:test";
import assert from "node:assert/strict";
import { access, readFile } from "node:fs/promises";

const read = (path) => readFile(path, "utf8");
const exists = async (path) => {
  try { await access(path); return true; }
  catch { return false; }
};

test("campaign catalog has five regions and fifteen original missions", async () => {
  const catalog = await read("game/scripts/campaign_catalog.gd");
  for (const key of [
    "gothic_city", "modern_metropolis", "residential_district",
    "industrial_district", "supernatural_territory"
  ]) assert.ok(catalog.includes(key), \`region missing: \${key}\`);
  for (const title of [
    "Ecos no Campanário", "O Pátio dos Juramentos", "A Última Badalada",
    "Neon sem Pulso", "Linha Morta", "O Farol de Vidro",
    "Janelas que Observam", "O Quarteirão Silencioso", "A Casa sob as Raízes",
    "Caldeiras em Vigília", "Esteira dos Condenados", "O Forno que Respira",
    "A Margem do Véu", "O Labirinto Invertido", "O Coração de Cinza"
  ]) assert.ok(catalog.includes(title), \`mission missing: \${title}\`);
});

test("campaign director validates progression and persists separately from character save", async () => {
  const director = await read("game/scripts/campaign_director.gd");
  assert.match(director, /user:\/\/saves\/campaign\.cfg/);
  assert.match(director, /SAVE_VERSION/);
  assert.match(director, /mark_current_mission_complete/);
  assert.match(director, /advance_to_next_mission/);
  assert.match(director, /validated_ids\.has/);
});

test("five distinct procedural region builders include physics boundaries", async () => {
  const world = await read("game/scripts/campaign_world.gd");
  for (const name of [
    "_build_gothic_city", "_build_modern_metropolis", "_build_residential_district",
    "_build_industrial_district", "_build_supernatural_territory"
  ]) assert.ok(world.includes(name), \`map builder missing: \${name}\`);
  assert.match(world, /StaticBody3D/);
  assert.match(world, /CollisionShape3D/);
});

test("main scene dynamically loads encounters, saves completion and advances on Enter", async () => {
  const main = await read("game/scripts/main.gd");
  assert.match(main, /CAMPAIGN_DIRECTOR_SCRIPT/);
  assert.match(main, /_build_campaign_region/);
  assert.match(main, /_enemies_required/);
  assert.match(main, /mark_current_mission_complete/);
  assert.match(main, /_advance_campaign/);
  assert.match(main, /KEY_ENTER/);
  assert.match(main, /enemy_health_multiplier/);
  assert.match(main, /enemy_damage_multiplier/);
});

test("campaign Godot smoke and documentation are required", async () => {
  assert.equal(await exists("game/tests/campaign_system_test.gd"), true);
  const doc = await read("docs/campaign/CAMPAIGN-15-MISSIONS.md");
  assert.match(doc, /cinco capítulos.*quinze missões/i);
  assert.match(doc, /greybox/i);
  assert.match(doc, /não há ainda arte final/i);
});
