import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(path, "utf8");

test("visão do produto e roadmap identificam Godot 4.8 como engine oficial", async () => {
  const vision = await read("docs/product/vision.md");
  const roadmap = await read("docs/production/roadmap.md");
  const adr = await read("docs/decisions/ADR-0001-engine-selection.md");

  assert.match(vision, /Godot Engine 4\.8/);
  assert.doesNotMatch(vision, /engine ainda não foi escolhida/i);
  assert.match(roadmap, /Godot Engine 4\.8/);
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
    assert.doesNotMatch(content, /e49958a|51576870458/, `${path} contém evidência de CI obsoleta`);
  }
});

test("documentação distingue protótipo técnico de homologação visual, benchmark e multiplayer", async () => {
  const adr = await read("docs/decisions/ADR-0001-engine-selection.md");
  const pr = await read("docs/production/PR-002.md");
  const camera = await read("docs/visual/camera-modes.md");

  for (const content of [adr, pr, camera]) {
    assert.match(content, /homologação visual/i);
    assert.match(content, /benchmark/i);
    assert.match(content, /multiplayer/i);
  }
});
