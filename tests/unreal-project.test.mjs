import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(path, "utf8");

test("Unreal project is pinned to 5.9 and declares its runtime module", async () => {
  const project = JSON.parse(await read("Unreal/VampireDarkWorld.uproject"));
  assert.equal(project.EngineAssociation, "5.9");
  assert.ok(project.Modules.some((module) => module.Name === "VampireDarkWorld" && module.Type === "Runtime"));
});

test("C++ player keeps one Pawn with isometric and first-person cameras", async () => {
  const header = await read("Unreal/Source/VampireDarkWorld/Public/VDWCharacter.h");
  const source = await read("Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp");
  assert.match(header, /AVDWCharacter\s*:\s*public\s+ACharacter/);
  assert.match(header, /IsometricCamera/);
  assert.match(header, /FirstPersonCamera/);
  assert.match(source, /ProjectionMode = ECameraProjectionMode::Orthographic/);
  assert.match(source, /FirstPersonCamera->FieldOfView/);
  assert.match(source, /SetActive\(!bUseFirstPerson\)/);
  assert.match(source, /SetActive\(bUseFirstPerson\)/);
  assert.match(source, /SetCameraMode\(NewMode\)/);
});

test("GameMode selects the one dual-camera character class", async () => {
  const gameMode = await read("Unreal/Source/VampireDarkWorld/Private/VDWGameMode.cpp");
  assert.match(gameMode, /DefaultPawnClass = AVDWCharacter::StaticClass\(\)/);
});

test("desktop renderer baseline and input contracts are versioned", async () => {
  const renderer = await read("Unreal/Config/DefaultEngine.ini");
  const input = await read("Unreal/Config/DefaultInput.ini");
  assert.match(renderer, /r\.DynamicGlobalIlluminationMethod=1/);
  assert.match(renderer, /r\.Nanite\.ProjectEnabled=True/);
  assert.match(renderer, /r\.Shadow\.Virtual\.Enable=1/);
  for (const action of ["MoveForward", "ToggleCamera", "SelectHuman", "SelectVampire", "SelectWerewolf", "BasicAttack", "ClassAbility"]) {
    assert.ok(input.includes(action), `input mapping missing: ${action}`);
  }
});

test("repository clearly distinguishes Unreal bootstrap from legacy Godot prototype", async () => {
  const readme = await read("README.md");
  const oldGame = await read("game/README.md");
  const migration = await read("docs/production/UNREAL-MIGRATION-PLAN.md");
  const licenseNotice = await read("THIRD_PARTY_NOTICES/UNREAL_ENGINE.txt");
  assert.match(readme, /Unreal Engine 5\.9 é a engine oficial/i);
  assert.match(oldGame, /cliente legado/i);
  assert.match(migration, /ainda não é uma fatia vertical jogável/i);
  assert.match(migration, /build real do Unreal 5\.9/i);
  assert.match(licenseNotice, /EULA/i);
  assert.match(licenseNotice, /not distributed under the MIT license/i);
});
