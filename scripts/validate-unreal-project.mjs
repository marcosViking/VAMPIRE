import { access, readFile } from "node:fs/promises";

const requiredFiles = [
  "Unreal/VampireDarkWorld.uproject",
  "Unreal/Source/VampireDarkWorld/VampireDarkWorld.Build.cs",
  "Unreal/Source/VampireDarkWorld/Public/VDWCharacter.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp",
  "Unreal/Source/VampireDarkWorld/Private/VampireDarkWorld.cpp",
  "Unreal/Source/VampireDarkWorld.Target.cs",
  "Unreal/Source/VampireDarkWorldEditor.Target.cs",
  "Unreal/Source/VampireDarkWorld/Public/VDWGameMode.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWGameMode.cpp",
  ".github/workflows/unreal-build.yml",
  "Unreal/Source/VampireDarkWorld/Public/VDWEnemyCharacter.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWEnemyCharacter.cpp",
  "Unreal/Source/VampireDarkWorld/Public/VDWCharacterSaveGame.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWCharacterSaveGame.cpp",
  "Unreal/Config/DefaultEngine.ini",
  "Unreal/Config/DefaultInput.ini",
  "Unreal/Content/README.md",
  "Unreal/Source/VampireDarkWorld/Public/VDWHUD.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWHUD.cpp",
  "Unreal/Source/VampireDarkWorld/Public/VDWWorldPickup.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWWorldPickup.cpp"
];

async function read(path) {
  return readFile(path, "utf8");
}

function assert(condition, message) {
  if (!condition) throw new Error(message);
}

const missing = [];
for (const file of requiredFiles) {
  try {
    await access(file);
  } catch {
    missing.push(file);
  }
}
assert(missing.length === 0, "Unreal bootstrap files missing:\n" + missing.join("\n"));

const project = JSON.parse(await read("Unreal/VampireDarkWorld.uproject"));
assert(project.EngineAssociation === "5.9", "Unreal project must be pinned to EngineAssociation 5.9.");
assert(project.Modules?.some((module) => module.Name === "VampireDarkWorld" && module.Type === "Runtime"), "Runtime module declaration is missing.");

const buildRules = await read("Unreal/Source/VampireDarkWorld/VampireDarkWorld.Build.cs");
for (const module of ["Core", "CoreUObject", "Engine", "InputCore"]) {
  assert(buildRules.includes(`"${module}"`), `Build.cs dependency missing: ${module}`);
}

const characterHeader = await read("Unreal/Source/VampireDarkWorld/Public/VDWCharacter.h");
const characterSource = await read("Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp");
assert(/class\s+VAMPIREDARKWORLD_API\s+AVDWCharacter\s*:\s*public\s+ACharacter/.test(characterHeader), "AVDWCharacter must derive from ACharacter.");
assert(characterHeader.includes("EVDWCameraMode") && characterHeader.includes("EVDWCharacterClass"), "Camera and class enums are required.");
assert(characterHeader.includes("IsometricCamera") && characterHeader.includes("FirstPersonCamera"), "Both camera components must be declared.");
assert(characterSource.includes("ProjectionMode = ECameraProjectionMode::Orthographic"), "Isometric camera must use orthographic projection.");
assert(characterSource.includes("FirstPersonCamera->FieldOfView"), "First-person camera must use perspective FOV.");
assert(characterSource.includes("IsometricCamera->SetActive(!bUseFirstPerson)") && characterSource.includes("FirstPersonCamera->SetActive(bUseFirstPerson)"), "Camera switching must activate only one camera.");
for (const viewPart of ["FirstPersonLeftArm", "FirstPersonLeftHand", "FirstPersonMagicOrb", "FirstPersonMagicLight", "FirstPersonRightArm", "FirstPersonRightHand", "FirstPersonSwordBlade", "FirstPersonSwordGuard", "FirstPersonSwordGrip"]) {
  assert(characterHeader.includes(viewPart) && characterSource.includes(viewPart), `First-person presentation component missing: ${viewPart}`);
}
assert(characterSource.includes("FindEnemyInView") && characterSource.includes("LineTraceSingleByChannel") && characterSource.includes("FirstPersonCamera->GetForwardVector"), "First-person attacks must aim from the active camera.");
assert(characterSource.includes("UpdateFirstPersonPresentation") && characterSource.includes("FirstPersonAbilityPulseRemaining"), "First-person weapon sway and ability pulse are required.");

for (const contract of ["PerformBasicAttack", "ActivateClassAbility", "BuildProfile", "GainExperience", "SaveCharacter", "LoadCharacter", "TakeDamage", "FindEnemiesInRadius"]) {
  assert(characterHeader.includes(contract) || characterSource.includes(contract), `Player gameplay contract missing: ${contract}`);
}
assert(characterSource.includes("FirstPersonPivot") && characterHeader.includes("FirstPersonPivot"), "First-person pitch must be isolated to a camera pivot.");
assert(characterSource.includes("GetHitResultUnderCursor") && characterSource.includes("MoveDestination") && characterSource.includes("CommandTarget"), "Isometric point-and-click commands are required.");
assert(characterSource.includes("UseHealthPotion") && characterSource.includes("UseResourcePotion") && characterSource.includes("HealthPotions"), "Quick-use potion inventory is required.");
assert(characterHeader.includes("virtual void PossessedBy(AController* NewController) override;") && characterSource.includes("AVDWCharacter::PossessedBy"), "Cursor input must be initialized after player possession.");
assert(characterSource.includes("Toque Predatório") && characterSource.includes("Disparo Tático") && characterSource.includes("Ruptura Feral"), "Class ability names are missing.");
assert(characterSource.includes("SaveGameToSlot") && characterSource.includes("LoadGameFromSlot"), "Local save/load implementation is missing.");
assert(characterSource.includes("SchemaVersion") && characterSource.includes("CharacterClassId"), "Save schema validation and class mapping are missing.");
assert(characterSource.includes("IsFinite") && characterSource.includes("SetActorLocation"), "Save payload must validate finite values and restore location.");
assert(characterSource.includes("#include \"Engine/World.h\"") && characterSource.includes("#include \"CollisionQueryParams.h\""), "Explicit world/collision query includes are required.");

const enemyHeader = await read("Unreal/Source/VampireDarkWorld/Public/VDWEnemyCharacter.h");
const enemySource = await read("Unreal/Source/VampireDarkWorld/Private/VDWEnemyCharacter.cpp");
assert(enemyHeader.includes("AVDWEnemyCharacter") && enemySource.includes("AVDWEnemyCharacter::TakeDamage"), "Enemy actor contract is missing.");
assert(enemySource.includes("ApplyDamage") && enemySource.includes("GainExperience") && enemySource.includes("AddMovementInput"), "Enemy chase/combat/reward implementation is incomplete.");
assert(enemySource.includes("AttackCooldownRemaining") && enemySource.includes("bIsDead"), "Enemy attack cooldown and idempotent death are missing.");

const gameMode = await read("Unreal/Source/VampireDarkWorld/Private/VDWGameMode.cpp");
assert(gameMode.includes("DefaultPawnClass = AVDWCharacter::StaticClass()"), "GameMode must use the shared dual-camera character.");
assert(gameMode.includes("BuildPrototypeArena") && gameMode.includes("SpawnActor<AVDWEnemyCharacter>") && gameMode.includes("AVDWHUD::StaticClass()"), "A playable arena, enemies and HUD must be configured.");
assert(gameMode.includes("CathedralGlow") && gameMode.includes("MoonFill") && gameMode.includes("MoonDiscGlow") && gameMode.includes("SetVolumetricFog"), "Gothic first-person lighting, moon focal point and fog are required.");

const renderer = await read("Unreal/Config/DefaultEngine.ini");
for (const setting of ["r.DynamicGlobalIlluminationMethod=1", "r.ReflectionMethod=1", "r.Nanite.ProjectEnabled=True", "r.Shadow.Virtual.Enable=1"]) {
  assert(renderer.includes(setting), `Renderer baseline setting missing: ${setting}`);
}

const input = await read("Unreal/Config/DefaultInput.ini");
for (const action of ["MoveForward", "MoveRight", "ToggleCamera", "SelectHuman", "SelectVampire", "SelectWerewolf", "BasicAttack", "ClassAbility", "CommandClick", "ClassAbilityAlt", "UseHealthPotion", "UseResourcePotion", "SaveGame", "LoadGame", "CameraZoom"]) {
  assert(input.includes(`ActionName="${action}"`) || input.includes(`AxisName="${action}"`), `Input mapping missing: ${action}`);
}

const hudHeader = await read("Unreal/Source/VampireDarkWorld/Public/VDWHUD.h");
const hudSource = await read("Unreal/Source/VampireDarkWorld/Private/VDWHUD.cpp");
assert(hudHeader.includes("AVDWHUD") && hudSource.includes("DrawHUD") && hudSource.includes("DrawStatusBar"), "Playable HUD contract is missing.");
assert(hudSource.includes("RadarActors") && hudSource.includes("1ª PESSOA"), "Live enemy radar and first-person HUD are required.");
assert(hudSource.includes("1ª PESSOA") && hudSource.includes("CenterX"), "First-person reticle and mode label are required.");

const pickupHeader = await read("Unreal/Source/VampireDarkWorld/Public/VDWWorldPickup.h");
const pickupSource = await read("Unreal/Source/VampireDarkWorld/Private/VDWWorldPickup.cpp");
assert(pickupHeader.includes("EVDWPickupType") && pickupSource.includes("OnComponentBeginOverlap"), "Collectable pickup actor is missing.");
assert(pickupSource.includes("AddHealthPotion") && pickupSource.includes("AddResourcePotion"), "Potion pickup effects are missing.");

const adr = await read("docs/decisions/ADR-0001-engine-selection.md");
assert(/Unreal Engine 5\.9 passa a ser a engine oficial/i.test(adr), "ADR-0001 does not designate Unreal Engine 5.9 as official.");
assert(/Godot 4\.8/i.test(adr) && /legado/i.test(adr), "Legacy Godot status must be explicit.");

console.log("Unreal 5.9 source contract validated. This is not an UnrealBuildTool compilation or runtime test.");
