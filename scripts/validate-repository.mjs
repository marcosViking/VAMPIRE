import { access, readdir } from "node:fs/promises";
import path from "node:path";

const requiredFiles = [
  "README.md",
  "Unreal/VampireDarkWorld.uproject",
  "Unreal/README.md",
  "Unreal/Source/VampireDarkWorld/VampireDarkWorld.Build.cs",
  "Unreal/Source/VampireDarkWorld/Public/VDWCharacter.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp",
  "Unreal/Source/VampireDarkWorld/Public/VDWEnemyCharacter.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWEnemyCharacter.cpp",
  "Unreal/Source/VampireDarkWorld/Public/VDWCharacterSaveGame.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWCharacterSaveGame.cpp",
  "Unreal/Source/VampireDarkWorld/Private/VampireDarkWorld.cpp",
  "Unreal/Source/VampireDarkWorld.Target.cs",
  "Unreal/Source/VampireDarkWorldEditor.Target.cs",
  "Unreal/Source/VampireDarkWorld/Public/VDWGameMode.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWGameMode.cpp",
  "Unreal/Config/DefaultEngine.ini",
  "Unreal/Config/DefaultInput.ini",
  "Unreal/Config/DefaultGame.ini",
  "Unreal/Content/README.md",
  "docs/assets/ASSET-REGISTER.md",
  "docs/production/UNREAL-MIGRATION-PLAN.md",
  "scripts/validate-unreal-project.mjs",
  "tests/unreal-project.test.mjs",
  "CONTRIBUTING.md",
  "SECURITY.md",
  "package.json",
  ".github/workflows/ci.yml",
  ".github/workflows/unreal-build.yml",
  ".github/workflows/playtest-build.yml",
  ".github/pull_request_template.md",
  "docs/product/vision.md",
  "docs/architecture/system-overview.md",
  "docs/decisions/ADR-0001-engine-selection.md",
  "docs/decisions/ADR-0002-narrative-baseline.md",
  "docs/production/roadmap.md",
  "docs/campaign/CAMPAIGN-15-MISSIONS.md",
  "docs/production/PR-003.md",
  "docs/production/release-process.md",
  "docs/quality/definition-of-done.md",
  "docs/narrative/source-and-edition-governance.md",
  "docs/playtesting/PLAYTEST-0.2.0.md",
  "docs/playtesting/PLAYTEST-0.3.0.md",
  "docs/visual/VISUAL-PASS-0.3.0.md",
  "docs/playtesting/THIRD-PARTY-NOTICES.md",
  "game/project.godot",
  "game/export_presets.cfg",
  "game/scripts/character_profile.gd",
  "game/scripts/save_system.gd",
  "game/scripts/enemy_controller.gd",
  "game/scripts/dedicated_server.gd",
  "game/scripts/campaign_catalog.gd",
  "game/scripts/campaign_director.gd",
  "game/scripts/campaign_world.gd",
  "game/scripts/gothic_visuals.gd",
  "game/scenes/enemy.tscn",
  "game/scenes/dedicated_server.tscn",
  "game/tests/gameplay_vertical_slice_test.gd",
  "game/tests/campaign_system_test.gd",
  "game/tests/visual_presentation_test.gd",
  "scripts/build-playtest.sh",
  "scripts/run_dedicated_server_smoke.sh",
  "THIRD_PARTY_NOTICES/UNREAL_ENGINE.txt",
  "THIRD_PARTY_NOTICES/GODOT_LICENSE.txt",
  "THIRD_PARTY_NOTICES/GODOT_COPYRIGHT.txt",
  "tests/narrative-governance.test.mjs",
  "tests/repository-foundation.test.mjs",
  "tests/playtest-release.test.mjs",
  "tests/gameplay-vertical-slice.test.mjs",
  "tests/campaign-system.test.mjs"
];

const requiredDirectories = [
  ".github", "assets", "backend", "config", "docs", "docs/assets", "Unreal", "Unreal/Config", "Unreal/Content", "Unreal/Source", "Unreal/Source/VampireDarkWorld", "Unreal/Source/VampireDarkWorld/Public", "Unreal/Source/VampireDarkWorld/Private",
  "docs/playtesting", "docs/campaign", "game", "scripts", "tests",
  "tools", "THIRD_PARTY_NOTICES"
];

async function exists(target) {
  try {
    await access(target);
    return true;
  } catch {
    return false;
  }
}

async function countFiles(directory) {
  let total = 0;
  for (const entry of await readdir(directory, { withFileTypes: true })) {
    const fullPath = path.join(directory, entry.name);
    if (entry.isDirectory()) total += await countFiles(fullPath);
    else total += 1;
  }
  return total;
}

const missingFiles = [];
for (const file of requiredFiles) {
  if (!(await exists(file))) missingFiles.push(file);
}

const missingDirectories = [];
for (const directory of requiredDirectories) {
  if (!(await exists(directory))) missingDirectories.push(directory);
}

if (missingFiles.length || missingDirectories.length) {
  console.error("Falha na validação da fundação.");
  for (const item of missingFiles) console.error("Arquivo ausente: " + item);
  for (const item of missingDirectories) console.error("Diretório ausente: " + item);
  process.exitCode = 1;
} else {
  console.log("Validação concluída: " + requiredDirectories.length + " diretórios e " + await countFiles(".") + " arquivos.");
}
