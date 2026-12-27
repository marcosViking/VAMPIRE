import test from "node:test";
import assert from "node:assert/strict";
import { readFile, access } from "node:fs/promises";

const read = (path) => readFile(path, "utf8");

test("Visual Alpha 0.3.0 is explicitly versioned as the gothic visual reconstruction", async () => {
  const project = await read("game/project.godot");
  const guide = await read("docs/playtesting/PLAYTEST-0.3.0.md");

  assert.match(project, /config\/name="VAMPIRE — DARK WORLD \| Visual Alpha 0\.3\.0"/);
  assert.match(project, /config\/version="0\.3\.0"/);
  assert.match(project, /config\/features=PackedStringArray\("4\.8"\)/);
  assert.match(guide, /build experimental/i);
  assert.match(guide, /combate/i);
  assert.match(guide, /salvamento/i);
  assert.match(guide, /Cidade Velha/i);
  assert.match(guide, /primeira pessoa/i);
});

test("Windows export preset is tracked, x86_64 and does not carry export credentials", async () => {
  await assert.doesNotReject(access("game/export_presets.cfg"));
  const ignore = await read(".gitignore");
  const preset = await read("game/export_presets.cfg");

  assert.match(ignore, /!game\/export_presets\.cfg/);
  assert.match(preset, /name="Windows Desktop"/);
  assert.match(preset, /name="Linux Dedicated Server"/);
  assert.match(preset, /dedicated_server=true/);
  assert.match(preset, /custom_features="dedicated_server"/);
  assert.match(preset, /platform="Windows Desktop"/);
  assert.match(preset, /binary_format\/architecture="x86_64"/);
  assert.match(preset, /binary_format\/embed_pck=true/);
  assert.match(preset, /encrypt_pck=false/);
  assert.match(preset, /encrypt_directory=false/);
  assert.doesNotMatch(preset, /encryption_key|password|certificate|\.pfx|\.p12/i);
});

test("build script exports the chosen version, notices, manifest and checksums", async () => {
  const script = await read("scripts/build-playtest.sh");

  assert.match(script, /VAMPIRE_PLAYTEST_VERSION:-0\.3\.0-visual-alpha\.1/);
  assert.match(script, /--export-debug "Windows Desktop"/);
  assert.match(script, /PLAYTEST-0\.3\.0\.md/);
  assert.match(script, /GODOT_LICENSE\.txt/);
  assert.match(script, /GODOT_COPYRIGHT\.txt/);
  assert.match(script, /BUILD-INFO\.txt/);
  assert.match(script, /multiplayer_production=false/);
  assert.match(script, /git -C "\$ROOT_DIR" rev-parse HEAD/);
  assert.match(script, /rm -rf "\$SERVER_DIR"/);
  assert.match(script, /cat "\$SERVER_DIR\/BUILD-INFO.txt"/);
  assert.match(script, /sha256sum/);
  assert.match(script, /zip -9/);
  assert.match(script, /signed=false/);
  assert.match(script, /hardware_approved=false/);
  assert.match(script, /--export-debug "Linux Dedicated Server"/);
  assert.match(script, /run_dedicated_server_smoke\.sh/);
  assert.match(script, /Dedicated-Server-Linux-x86_64\.zip/);
});

test("playtest workflow runs gameplay and visual validation and uploads retained 0.3 artifact", async () => {
  const workflow = await read(".github/workflows/playtest-build.yml");

  assert.match(workflow, /feat\/vertical-slice-0\.2\.0/);
  assert.match(workflow, /release\/playtest-0\.1\.0/);
  assert.match(workflow, /VAMPIRE_PLAYTEST_VERSION: 0\.3\.0-visual-alpha\.1/);
  assert.match(workflow, /- main/);
  assert.match(workflow, /npm run validate/);
  assert.match(workflow, /npm test/);
  assert.match(workflow, /godot --headless --editor --path game --quit/);
  assert.match(workflow, /dual_camera_smoke_test\.gd/);
  assert.match(workflow, /visual_presentation_test\.gd/);
  assert.match(workflow, /gameplay_vertical_slice_test\.gd/);
  assert.match(workflow, /quit-after 8/);
  assert.match(workflow, /run_network_smoke\.sh/);
  assert.match(workflow, /build-playtest\.sh/);
  assert.match(workflow, /VAMPIRE-DARK-WORLD-0\.3\.0-visual-alpha\.1-Windows-x86_64\.zip/);
  assert.match(workflow, /actions\/upload-artifact/);
  assert.match(workflow, /retention-days: 30/);
  assert.match(workflow, /Upload Linux dedicated-server smoke artifact/);
  assert.match(workflow, /VAMPIRE-server-playtest-0\.3\.0/);

  const references = workflow
    .split(/\r?\n/)
    .filter((line) => /^\s*(?:-\s*)?uses:\s*/.test(line))
    .map((line) => line.trim().replace(/^(?:-\s*)?uses:\s*/, ""));

  assert.ok(references.length >= 4, "workflow deve declarar as actions necessárias");
  for (const reference of references) {
    assert.match(reference, /^[^@]+@[a-f0-9]{40}$/i, "Action não fixada em SHA completo: " + reference);
  }
});

test("release notices, guide and build manifest sources are present", async () => {
  const guide = await read("docs/playtesting/PLAYTEST-0.3.0.md");
  const notices = await read("docs/playtesting/THIRD-PARTY-NOTICES.md");
  const validator = await read("scripts/validate-repository.mjs");

  await assert.doesNotReject(access("THIRD_PARTY_NOTICES/GODOT_LICENSE.txt"));
  await assert.doesNotReject(access("THIRD_PARTY_NOTICES/GODOT_COPYRIGHT.txt"));
  assert.match(notices, /MIT/i);
  assert.match(notices, /COPYRIGHT\.txt/);
  assert.match(guide, /não assinada/i);
  assert.match(guide, /multiplayer de produção/i);
  assert.match(validator, /docs\/playtesting\/PLAYTEST-0\.3\.0\.md/);
  assert.match(validator, /game\/scripts\/character_profile\.gd/);
});


test("build provenance distinguishes checkout commit, PR source commit and source tree", async () => {
  const script = await read("scripts/build-playtest.sh");
  const workflow = await read(".github/workflows/playtest-build.yml");
  assert.match(script, /BUILD_SOURCE_COMMIT=/);
  assert.match(script, /BUILD_TREE=/);
  assert.match(script, /source_commit=%s/);
  assert.match(script, /tree=%s/);
  assert.match(workflow, /VAMPIRE_BUILD_BRANCH:/);
  assert.match(workflow, /VAMPIRE_BUILD_SOURCE_COMMIT:/);
});


test("the packaged Windows executable is exercised on a native Windows runner", async () => {
  const workflow = await read(".github/workflows/playtest-build.yml");
  assert.match(workflow, /windows-runtime-smoke/);
  assert.match(workflow, /runs-on: windows-latest/);
  assert.match(workflow, /actions\/download-artifact@[a-f0-9]{40}/i);
  assert.match(workflow, /VAMPIRE_EXPECTED_SOURCE_COMMIT/);
  assert.match(workflow, /Get-FileHash/);
  assert.match(workflow, /download-artifact extracts its wrapper archive/);
  assert.doesNotMatch(workflow, /Expected exactly one packaged Windows ZIP/);
  assert.match(workflow, /--script res:\/\/tests\/dual_camera_smoke_test\.gd/);
  assert.match(workflow, /--script res:\/\/tests\/visual_presentation_test\.gd/);
  assert.match(workflow, /--script res:\/\/tests\/gameplay_vertical_slice_test\.gd/);
  assert.match(workflow, /--quit-after 8/);
});
