import { access, readFile } from "node:fs/promises";

const requiredFiles = [
  "Unreal/VampireDarkWorld.uproject",
  "Unreal/Source/VampireDarkWorld/VampireDarkWorld.Build.cs",
  "Unreal/Source/VampireDarkWorld/VampireDarkWorld.Target.cs",
  "Unreal/Source/VampireDarkWorld/VampireDarkWorldEditor.Target.cs",
  "Unreal/Source/VampireDarkWorld/VampireDarkWorld.cpp",
  "Unreal/Source/VampireDarkWorld/Public/VDWCharacter.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWCharacter.cpp",
  "Unreal/Source/VampireDarkWorld/Public/VDWGameMode.h",
  "Unreal/Source/VampireDarkWorld/Private/VDWGameMode.cpp",
  "Unreal/Config/DefaultEngine.ini",
  "Unreal/Config/DefaultInput.ini",
  "Unreal/Content/README.md"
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
assert(characterSource.includes("BP_OnCharacterClassChanged") && characterSource.includes("BP_OnBasicAttackRequested") && characterSource.includes("BP_OnClassAbilityRequested"), "Blueprint extension events are missing.");

const gameMode = await read("Unreal/Source/VampireDarkWorld/Private/VDWGameMode.cpp");
assert(gameMode.includes("DefaultPawnClass = AVDWCharacter::StaticClass()"), "GameMode must use the shared dual-camera character.");

const renderer = await read("Unreal/Config/DefaultEngine.ini");
for (const setting of ["r.DynamicGlobalIlluminationMethod=1", "r.ReflectionMethod=1", "r.Nanite.ProjectEnabled=True", "r.Shadow.Virtual.Enable=1"]) {
  assert(renderer.includes(setting), `Renderer baseline setting missing: ${setting}`);
}

const input = await read("Unreal/Config/DefaultInput.ini");
for (const action of ["MoveForward", "MoveRight", "ToggleCamera", "SelectHuman", "SelectVampire", "SelectWerewolf", "BasicAttack", "ClassAbility"]) {
  assert(input.includes(`ActionName="${action}"`) || input.includes(`AxisName="${action}"`), `Input mapping missing: ${action}`);
}

const adr = await read("docs/decisions/ADR-0001-engine-selection.md");
assert(/Unreal Engine 5\.9 passa a ser a engine oficial/i.test(adr), "ADR-0001 does not designate Unreal Engine 5.9 as official.");
assert(/Godot 4\.8/i.test(adr) && /legado/i.test(adr), "Legacy Godot status must be explicit.");

console.log("Unreal 5.9 source contract validated. This is not an UnrealBuildTool compilation or runtime test.");
