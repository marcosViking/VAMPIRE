extends Node3D
class_name VampireCampaignWorld

const VISUALS = preload("res://scripts/gothic_visuals.gd")


func build_region(region: Dictionary, mission: Dictionary) -> void:
	var region_id := String(region.get("id", "gothic_city"))
	var ground_color := Color(String(region.get("ground_color", "#25232b")))
	_add_ground(ground_color)
	_add_boundary()
	match region_id:
		"gothic_city":
			_build_gothic_city(region)
		"modern_metropolis":
			_build_modern_metropolis(region)
		"residential_district":
			_build_residential_district(region)
		"industrial_district":
			_build_industrial_district(region)
		"supernatural_territory":
			_build_supernatural_territory(region)
		_:
			_build_gothic_city(region)

	var landmark := Node3D.new()
	landmark.name = "RegionLandmark_" + region_id
	landmark.set_meta("region_name", String(region.get("name", "Região desconhecida")))
	landmark.set_meta("mission_id", String(mission.get("id", "")))
	add_child(landmark)


func _add_ground(ground_color: Color) -> void:
	var floor_body := StaticBody3D.new()
	floor_body.name = "Ground"
	add_child(floor_body)
	var floor_size := Vector3(64.0, 1.0, 64.0)
	var floor_shape := BoxShape3D.new()
	floor_shape.size = floor_size
	var collision := CollisionShape3D.new()
	collision.position.y = -0.5
	collision.shape = floor_shape
	floor_body.add_child(collision)
	var floor_mesh := BoxMesh.new()
	floor_mesh.size = floor_size
	var floor_visual := MeshInstance3D.new()
	floor_visual.name = "WetCobblestone"
	floor_visual.position.y = -0.5
	floor_visual.mesh = floor_mesh
	floor_visual.material_override = VISUALS.cobblestone_material(ground_color)
	floor_body.add_child(floor_visual)


func _add_boundary() -> void:
	var wall := VISUALS.stone_material(Color("#12141b"))
	VISUALS.add_box(self, "NorthBoundary", Vector3(0.0, 2.0, -31.0), Vector3(64.0, 4.0, 1.0), wall, true)
	VISUALS.add_box(self, "SouthBoundary", Vector3(0.0, 2.0, 31.0), Vector3(64.0, 4.0, 1.0), wall, true)
	VISUALS.add_box(self, "WestBoundary", Vector3(-31.0, 2.0, 0.0), Vector3(1.0, 4.0, 64.0), wall, true)
	VISUALS.add_box(self, "EastBoundary", Vector3(31.0, 2.0, 0.0), Vector3(1.0, 4.0, 64.0), wall, true)


func _build_gothic_city(region: Dictionary) -> void:
	var stone := VISUALS.stone_material(Color(String(region.get("wall_color", "#45404a"))))
	var dark_stone := VISUALS.stone_material(Color("#292832"))
	var roof := VISUALS.metal_material(Color("#242229"))
	var iron := VISUALS.metal_material(Color("#211e24"))
	var stained_glass := VISUALS.emissive_material(Color("#5b233d"), 0.46)
	var warm_glass := VISUALS.emissive_material(Color("#e0a16a"), 0.68)
	var gold := VISUALS.metal_material(Color("#8a683f"))
	var banner_red := Color("#591d32")
	var banner_black := Color("#171820")

	# Cathedral massing, buttresses and the rose window create the far focal point.
	VISUALS.add_box(self, "CathedralNave",
		Vector3(0.0, 4.8, -23.0), Vector3(15.5, 9.6, 12.0), stone, true)
	VISUALS.add_box(self, "CathedralRoofRidge",
		Vector3(0.0, 10.0, -23.0), Vector3(2.4, 0.65, 13.2), roof)
	for side in [-1.0, 1.0]:
		var x := side * 7.35
		VISUALS.add_box(self, "CathedralButtress_%d" % int(side),
			Vector3(x, 5.3, -16.5), Vector3(1.0, 10.6, 1.55), dark_stone)
		VISUALS.add_box(self, "CathedralButtressCap_%d" % int(side),
			Vector3(x, 10.6, -16.5), Vector3(1.55, 0.55, 2.0), roof)
		VISUALS.add_tower(self, "CathedralTower_%d" % int(side),
			Vector3(side * 7.0, 0.0, -22.5), 1.65, 13.8, stone, roof, stained_glass)
		VISUALS.add_banner(self, "CathedralBanner_%d" % int(side),
			Vector3(side * 7.0, 9.4, -20.55), banner_red if side < 0.0 else banner_black)

	VISUALS.add_lancet_window(self, "CathedralLancetWest",
		Vector3(-3.6, 3.5, 0.0), 2.0, 4.5, -16.78, roof, stained_glass)
	VISUALS.add_lancet_window(self, "CathedralLancetEast",
		Vector3(3.6, 3.5, 0.0), 2.0, 4.5, -16.78, roof, stained_glass)
	VISUALS.add_rose_window(self, "CathedralRoseWindow",
		Vector3(0.0, 7.25, 0.0), 1.65, -16.84, roof, stained_glass)
	VISUALS.add_arch(self, "CathedralGreatPortal",
		Vector3(0.0, 0.0, -16.58), 4.2, 6.6, 0.72, roof, 0.42)
	VISUALS.add_box(self, "CathedralPortalShadow",
		Vector3(0.0, 2.2, -16.45), Vector3(2.5, 4.25, 0.08), iron)
	VISUALS.add_box(self, "CathedralPortalWarmth",
		Vector3(0.0, 1.2, -16.36), Vector3(0.48, 1.9, 0.06), warm_glass)
	VISUALS.add_box(self, "CathedralFrontCornice",
		Vector3(0.0, 9.1, -16.7), Vector3(15.8, 0.42, 0.6), roof)
	VISUALS.add_cone(self, "CathedralCrossBase",
		Vector3(0.0, 12.3, -23.0), 0.34, 1.0, gold)
	VISUALS.add_box(self, "CathedralCrossHorizontal",
		Vector3(0.0, 12.65, -23.0), Vector3(1.1, 0.12, 0.12), gold)
	VISUALS.add_box(self, "CathedralCrossVertical",
		Vector3(0.0, 12.8, -23.0), Vector3(0.12, 1.3, 0.12), gold)

	# Tall, narrow townhouses frame the main lane without blocking the arena.
	var house_positions := [-21.0, 21.0]
	var depths := [-15.0, -2.0, 12.0]
	for side in house_positions:
		for index in range(depths.size()):
			var height := 8.4 + float((index + int(abs(side))) % 3) * 1.1
			VISUALS.add_gothic_house(self, "OldTown_%d_%d" % [int(side), index],
				Vector3(side, 0.0, depths[index]), 7.5, 8.8, height,
				stone if index != 1 else dark_stone, roof, warm_glass if index == 0 else stained_glass)

	# An open pointed gate gives the street a strong foreground silhouette.
	VISUALS.add_arch(self, "OldTownGate",
		Vector3(0.0, 0.0, -8.5), 15.0, 8.2, 0.9, dark_stone, 0.55)
	VISUALS.add_box(self, "OldTownGateCornice",
		Vector3(0.0, 8.05, -8.5), Vector3(15.8, 0.42, 1.35), roof)
	VISUALS.add_banner(self, "GateBannerLeft", Vector3(-5.5, 4.7, -7.95), banner_red)
	VISUALS.add_banner(self, "GateBannerRight", Vector3(5.5, 4.7, -7.95), banner_black)

	# Wet street furniture, warm lantern pools and a fountain make the play space readable.
	for index in range(4):
		var z := 15.0 - float(index) * 10.0
		VISUALS.add_street_lamp(self, "StreetLamp_%02d" % index,
			Vector3(-8.4, 0.0, z), index < 3)
		VISUALS.add_street_lamp(self, "StreetLamp_%02d" % (index + 4),
			Vector3(8.4, 0.0, z - 4.0), index < 2)

	var fountain_stone := VISUALS.stone_material(Color("#514852"))
	VISUALS.add_cylinder(self, "PlazaFountainBase", Vector3(12.2, 0.24, 1.0), 2.3, 0.48, fountain_stone, 24)
	VISUALS.add_cylinder(self, "PlazaFountainBowl", Vector3(12.2, 0.86, 1.0), 1.85, 0.34, fountain_stone, 24)
	VISUALS.add_cylinder(self, "PlazaFountainWater", Vector3(12.2, 1.08, 1.0), 1.55, 0.08,
		VISUALS.emissive_material(Color("#39475a"), 0.16), 24)
	VISUALS.add_cylinder(self, "PlazaFountainObelisk", Vector3(12.2, 1.85, 1.0), 0.24, 1.5, gold, 12)
	VISUALS.add_sphere(self, "FountainBloodMoon",
		Vector3(12.2, 2.75, 1.0), 0.32, VISUALS.emissive_material(Color("#7e304e"), 0.9))

	# Cemetery, broken iron fencing and markers sit outside the central combat lane.
	for index in range(7):
		var x := 17.5 + float(index % 4) * 3.1
		var z := 15.0 + float(index / 4) * 4.4
		VISUALS.add_gravestone(self, "Gravestone_%02d" % index,
			Vector3(x, 0.0, z), dark_stone, gold)
		VISUALS.add_gravestone(self, "Gravestone_West_%02d" % index,
			Vector3(-x, 0.0, z - 2.0), dark_stone, gold)
	for index in range(6):
		var x := -25.0 + float(index) * 10.0
		VISUALS.add_box(self, "CemeteryFencePost_%02d" % index,
			Vector3(x, 0.85, 13.8), Vector3(0.18, 1.7, 0.18), iron)
		if index < 5:
			VISUALS.add_box(self, "CemeteryFenceRail_%02d" % index,
				Vector3(x + 5.0, 0.55, 13.8), Vector3(9.8, 0.11, 0.1), iron)
			VISUALS.add_box(self, "CemeteryFenceRailUpper_%02d" % index,
				Vector3(x + 5.0, 1.15, 13.8), Vector3(9.8, 0.11, 0.1), iron)

	# Small details: bollards, discarded stone blocks and rain puddles.
	var puddle := StandardMaterial3D.new()
	puddle.albedo_color = Color("#202832")
	puddle.metallic = 0.24
	puddle.roughness = 0.19
	for index in range(8):
		var side := -1.0 if index % 2 == 0 else 1.0
		var x := side * (4.0 + float(index % 3) * 1.2)
		var z := 20.0 - float(index) * 5.5
		VISUALS.add_box(self, "StreetPuddle_%02d" % index,
			Vector3(x, 0.012, z), Vector3(1.8 + float(index % 2), 0.025, 0.8), puddle)
	for index in range(5):
		var x := -14.0 + float(index) * 7.0
		VISUALS.add_cylinder(self, "StreetBollard_%02d" % index,
			Vector3(x, 0.45, 22.0), 0.17, 0.9, iron, 10)


func _build_modern_metropolis(region: Dictionary) -> void:
	var glass := VISUALS.stone_material(Color(String(region.get("wall_color", "#263c4a"))))
	var metal := VISUALS.metal_material(Color("#1c2935"))
	var neon := VISUALS.emissive_material(Color(String(region.get("accent_color", "#23a9b7"))), 1.4)
	var pink := VISUALS.emissive_material(Color(String(region.get("light_color", "#d45e9b"))), 1.25)
	VISUALS.add_box(self, "VesperTower", Vector3(-19.0, 12.5, -19.0), Vector3(9.0, 25.0, 9.0), glass, true)
	VISUALS.add_box(self, "GlassExchange", Vector3(18.0, 9.5, -17.0), Vector3(11.0, 19.0, 10.0), glass, true)
	VISUALS.add_box(self, "TransitHub", Vector3(0.0, 3.5, -25.0), Vector3(18.0, 7.0, 5.0), metal, true)
	for index in range(8):
		var x := -23.0 + float(index) * 6.5
		VISUALS.add_box(self, "VesperWindowBand_%02d" % index,
			Vector3(x, 10.0 + float(index % 3) * 2.8, -14.35),
			Vector3(2.3, 0.26, 0.16), neon)
		VISUALS.add_box(self, "ExchangeWindowBand_%02d" % index,
			Vector3(18.0, 3.0 + float(index) * 1.8, -11.85),
			Vector3(11.2, 0.14, 0.16), pink)
	VISUALS.add_cylinder(self, "AntennaOne", Vector3(-19.0, 15.5, -19.0), 0.22, 31.0, neon, 10)
	VISUALS.add_cylinder(self, "AntennaTwo", Vector3(18.0, 13.0, -17.0), 0.18, 26.0, pink, 10)


func _build_residential_district(region: Dictionary) -> void:
	var plaster := VISUALS.stone_material(Color(String(region.get("wall_color", "#555143"))))
	var green := VISUALS.emissive_material(Color(String(region.get("accent_color", "#8d985a"))), 0.18)
	var warm := VISUALS.emissive_material(Color(String(region.get("light_color", "#c6a779"))), 0.55)
	var roof := VISUALS.metal_material(Color("#3a332d"))
	for index in range(5):
		var x := -22.0 + float(index) * 11.0
		var z := -21.0 if index % 2 == 0 else -12.0
		VISUALS.add_box(self, "House_%02d" % index,
			Vector3(x, 2.75, z), Vector3(7.0, 5.5, 7.0), plaster, true)
		VISUALS.add_box(self, "HouseRoof_%02d" % index,
			Vector3(x, 5.7, z), Vector3(7.8, 0.55, 7.8), roof)
		VISUALS.add_box(self, "HouseWindow_%02d" % index,
			Vector3(x, 2.5, z + 3.61), Vector3(1.5, 1.3, 0.13), warm)
		VISUALS.add_box(self, "GardenWall_%02d" % index,
			Vector3(x, 0.5, z + 6.0), Vector3(7.5, 1.0, 0.35), green, true)
	VISUALS.add_cylinder(self, "OldOakTrunk", Vector3(0.0, 4.0, -2.0), 1.4, 8.0, roof, 12)
	VISUALS.add_sphere(self, "OldOakCanopy", Vector3(0.0, 8.0, -2.0), 4.5, green, Vector3(1.0, 0.8, 1.0))
	for index in range(4):
		VISUALS.add_street_lamp(self, "GardenLamp_%02d" % index,
			Vector3(-12.0 + float(index) * 8.0, 0.0, 12.0), index < 2)


func _build_industrial_district(region: Dictionary) -> void:
	var steel := VISUALS.metal_material(Color(String(region.get("wall_color", "#494d50"))))
	var orange := VISUALS.emissive_material(Color(String(region.get("accent_color", "#d06b32"))), 1.3)
	var amber := VISUALS.emissive_material(Color(String(region.get("light_color", "#e3bb65"))), 0.8)
	VISUALS.add_box(self, "IronBlackFactory", Vector3(0.0, 5.0, -22.0), Vector3(19.0, 10.0, 12.0), steel, true)
	VISUALS.add_box(self, "LoadingBayWest", Vector3(-20.0, 3.5, -13.0), Vector3(8.0, 7.0, 8.0), steel, true)
	VISUALS.add_box(self, "LoadingBayEast", Vector3(20.0, 3.5, -13.0), Vector3(8.0, 7.0, 8.0), steel, true)
	for index in range(3):
		var x := -7.0 + float(index) * 7.0
		VISUALS.add_cylinder(self, "Smokestack_%02d" % index,
			Vector3(x, 9.5 + float(index % 2), -25.0), 1.2, 19.0 + float(index % 2) * 3.0, steel, 16)
		VISUALS.add_box(self, "StackWarningBand_%02d" % index,
			Vector3(x, 8.0, -23.7), Vector3(2.5, 0.35, 0.2), orange)
	VISUALS.add_box(self, "HotConveyor", Vector3(0.0, 0.7, 13.0), Vector3(17.0, 1.4, 2.0), orange, true)
	VISUALS.add_cylinder(self, "PressureTank", Vector3(22.0, 4.0, 13.0), 2.0, 8.0, amber, 20)
	for index in range(5):
		VISUALS.add_cylinder(self, "Pipe_%02d" % index,
			Vector3(-17.0 + float(index) * 8.0, 1.4, 5.0), 0.18, 14.0, steel, 10)


func _build_supernatural_territory(region: Dictionary) -> void:
	var obsidian := VISUALS.stone_material(Color(String(region.get("wall_color", "#30243f"))))
	var violet := VISUALS.emissive_material(Color(String(region.get("accent_color", "#9d4be0"))), 1.55)
	var teal := VISUALS.emissive_material(Color(String(region.get("light_color", "#55c7c1"))), 1.35)
	VISUALS.add_box(self, "VeilAltar", Vector3(0.0, 1.5, -22.0), Vector3(12.0, 3.0, 8.0), obsidian, true)
	for side in [-1.0, 1.0]:
		VISUALS.add_cylinder(self, "RiftPillar_%d" % int(side),
			Vector3(side * 17.0, 11.0, -12.0), 1.8, 22.0, violet if side < 0.0 else teal, 18)
		VISUALS.add_cone(self, "RiftPillarCrown_%d" % int(side),
			Vector3(side * 17.0, 23.0, -12.0), 2.2, 5.0, obsidian)
		VISUALS.add_cylinder(self, "ObsidianMonolith_%d" % int(side),
			Vector3(side * 23.0, 7.5, 10.0), 1.5, 15.0, obsidian, 12)
	VISUALS.add_box(self, "RiftHorizon", Vector3(0.0, 5.5, -27.0), Vector3(18.0, 0.28, 0.3), violet)
	VISUALS.add_box(self, "VeilPulse", Vector3(0.0, 1.8, -17.6), Vector3(8.0, 0.35, 0.25), teal)
