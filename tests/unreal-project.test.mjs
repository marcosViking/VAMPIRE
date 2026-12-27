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
  assert.ok(source.includes("void AVDWCharacter::SetCameraMode(EVDWCameraMode NewMode)"));
  assert.ok(source.includes("SetCameraMode(CameraMode == EVDWCameraMode::Isometric"));
});

test("the C++ player implements all three class profiles, combat and versioned persistence", async () => {
  const header = await read("Unreal/Source/VampireDarkWorld/Public/VDWCharacter.h");
  const source = await read("Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp");
  const save = await read("Unreal/Source/VampireDarkWorld/Public/VDWCharacterSaveGame.h");
  for (const ability of ["Disparo Tático", "Toque Predatório", "Ruptura Feral"]) {
    assert.ok(source.includes(ability), `Class ability missing: ${ability}`);
  }
  for (const behavior of ["PerformBasicAttack", "ActivateClassAbility", "GainExperience", "SaveCharacter", "LoadCharacter", "TakeDamage"]) {
    assert.ok(header.includes(behavior) || source.includes(behavior), `Gameplay behavior missing: ${behavior}`);
  }
  assert.match(source, /FeralDamageMultiplier/);
  assert.match(source, /AbilityHealing/);
  assert.match(source, /SaveGameToSlot/);
  assert.match(source, /LoadGameFromSlot/);
  assert.match(source, /SchemaVersion/);
  assert.match(save, /CurrentSchemaVersion = 2/);
});

test("first-person mode renders arms, blade, blood magic and camera-aimed combat", async () => {
  const header = await read("Unreal/Source/VampireDarkWorld/Public/VDWCharacter.h");
  const source = await read("Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp");
  const hud = await read("Unreal/Source/VampireDarkWorld/Private/VDWHUD.cpp");
  for (const viewPart of [
    "FirstPersonLeftArm", "FirstPersonLeftHand", "FirstPersonMagicOrb",
    "FirstPersonMagicLight", "FirstPersonRightArm", "FirstPersonRightHand",
    "FirstPersonSwordBlade", "FirstPersonSwordGuard", "FirstPersonSwordGrip"
  ]) {
    assert.ok(header.includes(viewPart), `first-person view model part missing: ${viewPart}`);
  }
  assert.match(source, /FindEnemyInView/);
  assert.match(source, /LineTraceSingleByChannel/);
  assert.match(source, /FirstPersonAbilityPulseRemaining/);
  assert.match(source, /UpdateFirstPersonPresentation/);
  assert.match(source, /FirstPersonCamera->GetForwardVector/);
  assert.match(hud, /1ª PESSOA/);
  assert.match(hud, /CenterX/);
});

test("gothic first-person arena lighting and set dressing are configured", async () => {
  const gameMode = await read("Unreal/Source/VampireDarkWorld/Private/VDWGameMode.cpp");
  assert.match(gameMode, /CathedralGlow/);
  assert.match(gameMode, /MoonFill/);
  assert.match(gameMode, /MoonDiscGlow/);
  assert.match(gameMode, /SpawnTorch/);
  assert.match(gameMode, /SetVolumetricFog/);
  assert.match(gameMode, /rose-window|rose/i);
});

test("enemy C++ class chases, attacks, dies once and awards XP", async () => {
  const header = await read("Unreal/Source/VampireDarkWorld/Public/VDWEnemyCharacter.h");
  const source = await read("Unreal/Source/VampireDarkWorld/Private/VDWEnemyCharacter.cpp");
  assert.match(header, /class VAMPIREDARKWORLD_API AVDWEnemyCharacter/);
  assert.match(source, /AddMovementInput/);
  assert.match(source, /ApplyDamage/);
  assert.match(source, /GainExperience/);
  assert.match(source, /bIsDead/);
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


test("playable isometric ARPG slice includes point-and-click, consumables, HUD and arena", async () => {
  const playerHeader = await read("Unreal/Source/VampireDarkWorld/Public/VDWCharacter.h");
  const playerSource = await read("Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp");
  const enemySource = await read("Unreal/Source/VampireDarkWorld/Private/VDWEnemyCharacter.cpp");
  const gameMode = await read("Unreal/Source/VampireDarkWorld/Private/VDWGameMode.cpp");
  const hud = await read("Unreal/Source/VampireDarkWorld/Private/VDWHUD.cpp");
  const pickup = await read("Unreal/Source/VampireDarkWorld/Private/VDWWorldPickup.cpp");
  const input = await read("Unreal/Config/DefaultInput.ini");

  assert.match(playerSource, /GetHitResultUnderCursor/);
  assert.match(playerSource, /MoveDestination/);
  assert.match(playerSource, /CommandTarget/);
  assert.match(playerHeader, /GetHealthPotionCount/);
  assert.match(playerSource, /UseHealthPotion/);
  assert.match(playerSource, /UseResourcePotion/);
  assert.match(playerSource, /PossessedBy/);
  assert.match(enemySource, /SetPickupType/);
  assert.match(gameMode, /BuildPrototypeArena/);
  assert.match(gameMode, /SpawnActor<AVDWEnemyCharacter>/);
  assert.match(gameMode, /AVDWHUD::StaticClass/);
  assert.match(hud, /DrawHUD/);
  assert.match(hud, /GetCommandTarget/);
  assert.match(hud, /RadarActors/);
  assert.match(hud, /1ª PESSOA/);
  assert.match(pickup, /OnComponentBeginOverlap/);
  assert.match(input, /ActionName="CommandClick"/);
  assert.match(input, /ActionName="ClassAbilityAlt"/);
  assert.match(input, /ActionName="UseHealthPotion"/);
  assert.match(input, /ActionName="UseResourcePotion"/);
});

test("repository clearly distinguishes Unreal bootstrap from legacy Godot prototype", async () => {
  const readme = await read("README.md");
  const oldGame = await read("game/README.md");
  const migration = await read("docs/production/UNREAL-MIGRATION-PLAN.md");
  const licenseNotice = await read("THIRD_PARTY_NOTICES/UNREAL_ENGINE.txt");
  const nativeBuildWorkflow = await read(".github/workflows/unreal-build.yml");
  assert.match(readme, /Unreal Engine 5\.9 é a engine oficial/i);
  assert.match(oldGame, /cliente legado/i);
  assert.match(migration, /Port inicial em código-fonte; build Unreal pendente/i);
  assert.match(migration, /build Unreal pendente/i);
  assert.match(licenseNotice, /EULA/i);
  assert.match(licenseNotice, /not distributed under the MIT license/i);
  assert.match(nativeBuildWorkflow, /unreal-5\.9/);
  assert.match(nativeBuildWorkflow, /VAMPIRE_UNREAL_RUNNER_ENABLED/);
  assert.match(nativeBuildWorkflow, /Compile Editor target/);
  assert.match(nativeBuildWorkflow, /Compile Game target/);
});


test("prototype bootstrap preserves authored maps and their PlayerStart", async () => {
  const gameMode = await read("Unreal/Source/VampireDarkWorld/Private/VDWGameMode.cpp");
  assert.match(gameMode, /GetAllActorsOfClass\(World, APlayerStart::StaticClass\(\), ExistingStarts\)/);
  assert.match(gameMode, /if \(!ExistingStarts\.IsEmpty\(\)\)[\s\S]*?return;/);
  assert.doesNotMatch(gameMode, /ExistingStart->Destroy\(\)/);
});

test("prototype pickups refresh their visual after selecting the pickup type", async () => {
  const gameMode = await read("Unreal/Source/VampireDarkWorld/Private/VDWGameMode.cpp");
  assert.match(gameMode, /HealthPickup->SetPickupType\(EVDWPickupType::HealthPotion\)/);
  assert.match(gameMode, /ResourcePickup->SetPickupType\(EVDWPickupType::ResourcePotion\)/);
  assert.doesNotMatch(gameMode, /HealthPickup->PickupType\s*=/);
  assert.doesNotMatch(gameMode, /ResourcePickup->PickupType\s*=/);
});

test("gothic HUD is anchored at the bottom and separates XP from action slots", async () => {
  const hud = await read("Unreal/Source/VampireDarkWorld/Private/VDWHUD.cpp");
  assert.match(hud, /const float DockY = ScreenH - 142\.0f/);
  assert.match(hud, /const float XPY = DockY \+ 111\.0f/);
  assert.match(hud, /TEXT\("F"\), TEXT\("Q"\), TEXT\("4"\), TEXT\("5"\)/);
  assert.match(hud, /3ª PESSOA ISOMÉTRICA/);
  assert.match(hud, /1ª PESSOA \/ FPS/);
});


test("damage application translation units explicitly include UDamageType", async () => {
  const player = await read("Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp");
  const enemy = await read("Unreal/Source/VampireDarkWorld/Private/VDWEnemyCharacter.cpp");
  assert.match(player, /#include "GameFramework\/DamageType\.h"/);
  assert.match(enemy, /#include "GameFramework\/DamageType\.h"/);
  assert.match(player, /UDamageType::StaticClass\(\)/);
  assert.match(enemy, /UDamageType::StaticClass\(\)/);
});


test("player initialization avoids Blueprint events in the native constructor", async () => {
  const source = await read("Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp");
  const constructor = source.slice(
    source.indexOf("AVDWCharacter::AVDWCharacter()"),
    source.indexOf("void AVDWCharacter::PossessedBy")
  );
  assert.doesNotMatch(constructor, /BP_On[A-Za-z]+\(/);
  assert.match(source, /void AVDWCharacter::BeginPlay\(\)[\s\S]*?ApplyClassProfile\(true, false\)/);
});

test("switching from isometric to FPS synchronizes controller yaw", async () => {
  const source = await read("Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp");
  assert.match(source, /SetControlRotation\(FRotator\(LookPitch, GetActorRotation\(\)\.Yaw, 0\.0f\)\)/);
  assert.match(source, /static_cast<uint8>\(NewMode\) > static_cast<uint8>\(EVDWCameraMode::FirstPerson\)/);
});

test("save/load rejects invalid paths and restores clean movement state", async () => {
  const source = await read("Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp");
  assert.ok(source.includes('SlotName.Contains(TEXT("/"))'), "save/load must reject slash-based slot paths");
  assert.match(source, /CharacterLocation\.X/);
  assert.match(source, /HealthPotions > 20/);
  assert.match(source, /CommandTarget\.Reset\(\);[\s\S]*?MoveDestination = FVector::ZeroVector;[\s\S]*?bHasMoveDestination = false;/);
});


test("first-person sword swing keeps the complete weapon rig aligned", async () => {
  const source = await read("Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp");
  assert.match(source, /const FVector WeaponSwingOffset/);
  assert.match(source, /FirstPersonRightHand->SetRelativeLocation[\s\S]*?WeaponSwingOffset/);
  assert.match(source, /FirstPersonSwordBlade->SetRelativeLocation[\s\S]*?WeaponSwingOffset/);
  assert.match(source, /FirstPersonSwordGuard->SetRelativeLocation[\s\S]*?WeaponSwingOffset/);
  assert.match(source, /FirstPersonSwordGrip->SetRelativeLocation[\s\S]*?WeaponSwingOffset/);
});
