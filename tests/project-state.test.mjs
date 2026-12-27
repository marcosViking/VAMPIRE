import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(path, "utf8");

test("visão do produto e roadmap identificam Unreal 5.9 como engine oficial e Godot como legado", async () => {
  const vision = await read("docs/product/vision.md");
  const roadmap = await read("docs/production/roadmap.md");
  const adr = await read("docs/decisions/ADR-0001-engine-selection.md");

  assert.match(vision, /Unreal Engine 5\.9/);
  assert.doesNotMatch(vision, /engine ainda não foi escolhida/i);
  assert.match(roadmap, /Protótipo legado.*Godot 4[.]8/i);
  assert.match(adr, /Status:\*\* Aceita/i);
});

test("documentação não apresenta SHA/run antigo como CI atual", async () => {
  const paths = [
    "docs/decisions/ADR-0001-engine-selection.md",
    "docs/production/PR-002.md",
    "docs/production/roadmap.md",
    "docs/visual/camera-modes.md",
    "game/README.md"
  ];
  for (const path of paths) {
    const content = await read(path);
    assert.doesNotMatch(content, /e49958a|51576870458/, "arquivo contém evidência de CI obsoleta");
  }
});

test("documentação distingue protótipo técnico de homologação visual, benchmark e multiplayer", async () => {
  const docs = await Promise.all([
    read("docs/decisions/ADR-0001-engine-selection.md"),
    read("docs/production/PR-002.md"),
    read("docs/visual/camera-modes.md")
  ]);
  const combined = docs.join("\n");
  for (const requirement of [/homologação visual|inspeção visual/i, /benchmark/i, /multiplayer/i]) {
    assert.match(combined, requirement);
  }
});

test("protótipo multiplayer autoritativo rejeita entrada vertical e vetores fora do limite", async () => {
  const harness = await read("game/tests/network_harness.gd");
  const runner = await read("game/tests/network_smoke_test.gd");
  const workflow = await read(".github/workflows/ci.yml");

  assert.match(harness, /EXPECTED_CLIENTS:\s*int\s*=\s*2/);
  assert.match(harness, /create_server/);
  assert.match(harness, /create_client/);
  assert.match(harness, /@rpc\("any_peer"/);
  assert.match(harness, /multiplayer\.get_remote_sender_id\(\)/);
  assert.match(harness, /@rpc\("authority"/);
  assert.match(harness, /_server_rejected_oversized_direction/);
  assert.match(harness, /_server_rejected_vertical_direction/);
  assert.match(harness, /absf\(direction\.y\) > MAX_VERTICAL_INPUT/);
  assert.match(harness, /NETWORK_SERVER_REJECTED_VERTICAL_DIRECTION/);
  assert.match(harness, /_last_authoritative_sequence \+= 1/);
  assert.match(harness, /receive_authoritative_state\.rpc\(_authoritative_position, _last_authoritative_sequence\)/);
  assert.match(runner, /OS\.get_cmdline_user_args\(\)/);
  const launcher = await read("game/tests/run_network_smoke.sh");
  assert.match(launcher, /CLIENT1_PID/);
  assert.match(launcher, /CLIENT2_PID/);
  assert.match(launcher, /NETWORK_CLIENT_PASS/);
  const dedicatedRunner = await read("scripts/run_dedicated_server_smoke.sh");
  assert.match(dedicatedRunner, /server_pass=0/);
  assert.match(dedicatedRunner, /seq 1 20/);
  const client = await read("game/tests/network_smoke_test.gd");
  assert.match(client, /_quit_after_network_grace/);
  assert.match(client, /create_timer\(0\.5\)/);
  const dedicated = await read("game/scripts/dedicated_server.gd");
  const serverScene = await read("game/scenes/dedicated_server.tscn");
  assert.match(dedicated, /NETWORK_HARNESS_SCRIPT/);
  assert.match(dedicated, /127\.0\.0\.1/);
  assert.doesNotMatch(dedicated, /0\.0\.0\.0/);
  assert.doesNotMatch(await read("game/tests/network_harness.gd"), /0\.0\.0\.0/);
  assert.match(serverScene, /dedicated_server\.gd/);
  assert.match(harness, /EXPECTED_CLIENTS: int = 2/);
  assert.match(harness, /ENET_CHANNELS: int = 2/);
  assert.match(harness, /create_server\(port, MAX_CLIENTS, ENET_CHANNELS\)/);
  assert.match(harness, /create_client\(address, port, ENET_CHANNELS\)/);
  assert.match(harness, /_try_finish_server_after_replication\(\)\s*\n\s*return/);
  assert.match(workflow, /run_network_smoke\.sh/);
});

test("o protótipo possui silhuetas distintas e alternáveis para as três classes", async () => {
  const visual = await read("game/scripts/character_visual.gd");
  const controller = await read("game/scripts/player_controller.gd");
  const scene = await read("game/scenes/player.tscn");
  const smoke = await read("game/tests/dual_camera_smoke_test.gd");

  assert.match(visual, /_build_human/);
  assert.match(visual, /_build_vampire/);
  assert.match(visual, /_build_werewolf/);
  assert.match(controller, /KEY_1/);
  assert.match(controller, /KEY_2/);
  assert.match(controller, /KEY_3/);
  assert.match(scene, /res:\/\/scripts\/character_visual\.gd/);
  assert.match(smoke, /VampireCoatLeft/);
  assert.match(smoke, /WerewolfMuzzle/);
  assert.match(visual, /set_animation_speed/);
  assert.match(visual, /_animated_limbs/);
  assert.match(smoke, /balanço procedural/);
});

test("PR 02 define um marco de protótipo sem marcar entregas finais como concluídas", async () => {
  const pr = await read("docs/production/PR-002.md");
  assert.match(pr, /Critérios de aceite deste marco/i);
  assert.match(pr, /Fora do escopo deste merge — entregas posteriores/i);
  assert.match(pr, /Revisão independente do diff no HEAD atual/i);
  assert.match(pr, /não é o multiplayer do jogo/i);
});

test("PR 02 consome a baseline V5 e a política de conteúdo original da PR 01", async () => {
  const policy = await read("docs/narrative/source-and-edition-governance.md");
  const decision = await read("docs/decisions/ADR-0002-narrative-baseline.md");
  const vision = await read("docs/product/vision.md");

  assert.match(policy, /V5 é a referência canônica interna para o domínio Vampiro/i);
  assert.match(policy, /Todo conteúdo criado para VAMPIRE deve ser original/i);
  assert.match(policy, /Humanos e Lobisomens usam conteúdo e regras originais/i);
  assert.match(decision, /V5 é a única edição de referência interna/i);
  assert.match(vision, /V5 como baseline canônica interna/i);
  assert.match(vision, /conteúdo[\s\S]*originais/i);
  assert.doesNotMatch(vision, /sujeita à definição formal da edição/i);
});
