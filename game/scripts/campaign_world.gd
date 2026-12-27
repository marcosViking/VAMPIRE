extends Node3D
class_name VampireCampaignWorld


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
	var floor_material := StandardMaterial3D.new()
	floor_material.albedo_color = ground_color
	floor_material.roughness = 0.94
	var floor_visual := MeshInstance3D.new()
	floor_visual.position.y = -0.5
	floor_visual.mesh = floor_mesh
	floor_visual.material_override = floor_material
	floor_body.add_child(floor_visual)


func _add_boundary() -> void:
	var wall_color := Color("#111319")
	_add_box("NorthBoundary", Vector3(0.0, 0.0, -31.0), Vector3(64.0, 4.0, 1.0), wall_color)
	_add_box("SouthBoundary", Vector3(0.0, 0.0, 31.0), Vector3(64.0, 4.0, 1.0), wall_color)
	_add_box("WestBoundary", Vector3(-31.0, 0.0, 0.0), Vector3(1.0, 4.0, 64.0), wall_color)
	_add_box("EastBoundary", Vector3(31.0, 0.0, 0.0), Vector3(1.0, 4.0, 64.0), wall_color)


func _add_box(node_name: String, ground_position: Vector3, box_size: Vector3, color: Color, glow: bool = false) -> void:
	var body := StaticBody3D.new()
	body.name = node_name
	body.position = Vector3(ground_position.x, 0.0, ground_position.z)
	add_child(body)
	var shape := BoxShape3D.new()
	shape.size = box_size
	var collision := CollisionShape3D.new()
	collision.position.y = box_size.y * 0.5
	collision.shape = shape
	body.add_child(collision)
	var mesh := BoxMesh.new()
	mesh.size = box_size
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.82
	if glow:
		material.emission_enabled = true
		material.emission = color
		material.emission_energy_multiplier = 1.2
	var visual := MeshInstance3D.new()
	visual.position.y = box_size.y * 0.5
	visual.mesh = mesh
	visual.material_override = material
	body.add_child(visual)


func _add_cylinder(node_name: String, ground_position: Vector3, radius: float, height: float, color: Color, glow: bool = false) -> void:
	var body := StaticBody3D.new()
	body.name = node_name
	body.position = ground_position
	add_child(body)
	var shape := CylinderShape3D.new()
	shape.radius = radius
	shape.height = height
	var collision := CollisionShape3D.new()
	collision.position.y = height * 0.5
	collision.shape = shape
	body.add_child(collision)
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius * 1.12
	mesh.height = height
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.8
	if glow:
		material.emission_enabled = true
		material.emission = color
		material.emission_energy_multiplier = 1.35
	var visual := MeshInstance3D.new()
	visual.position.y = height * 0.5
	visual.mesh = mesh
	visual.material_override = material
	body.add_child(visual)


func _add_trim(node_name: String, base_position: Vector3, size: Vector3, color: Color) -> void:
	var mesh := BoxMesh.new()
	mesh.size = size
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.emission_enabled = true
	material.emission = color
	material.emission_energy_multiplier = 1.45
	var visual := MeshInstance3D.new()
	visual.name = node_name
	visual.position = base_position + Vector3(0.0, size.y * 0.5, 0.0)
	visual.mesh = mesh
	visual.material_override = material
	add_child(visual)


func _build_gothic_city(region: Dictionary) -> void:
	var stone := Color(String(region.get("wall_color", "#45404a")))
	var accent := Color(String(region.get("accent_color", "#a52f48")))
	var light := Color(String(region.get("light_color", "#d8a66c")))
	_add_box("CathedralNave", Vector3(0.0, 0.0, -22.0), Vector3(14.0, 8.0, 10.0), stone)
	_add_box("CathedralWestTower", Vector3(-5.3, 0.0, -21.0), Vector3(3.2, 15.0, 3.2), stone)
	_add_box("CathedralEastTower", Vector3(5.3, 0.0, -21.0), Vector3(3.2, 15.0, 3.2), stone)
	_add_trim("RoseWindow", Vector3(0.0, 8.0, -16.85), Vector3(4.2, 0.3, 0.18), accent)
	_add_box("WestGuildHall", Vector3(-21.0, 0.0, -8.0), Vector3(7.0, 8.0, 10.0), Color("#393640"))
	_add_box("EastGuildHall", Vector3(21.0, 0.0, -8.0), Vector3(7.0, 10.0, 10.0), Color("#3d3742"))
	_add_cylinder("BellTowerLantern", Vector3(0.0, 0.0, -27.0), 1.25, 2.2, light, true)
	for index in range(6):
		_add_box("Gravestone_%02d" % index, Vector3(-17.0 + float(index) * 6.5, 0.0, 18.0), Vector3(1.2, 1.8, 0.45), stone)


func _build_modern_metropolis(region: Dictionary) -> void:
	var glass := Color(String(region.get("wall_color", "#263c4a")))
	var neon := Color(String(region.get("accent_color", "#23a9b7")))
	var pink := Color(String(region.get("light_color", "#d45e9b")))
	_add_box("VesperTower", Vector3(-19.0, 0.0, -19.0), Vector3(9.0, 25.0, 9.0), glass)
	_add_box("GlassExchange", Vector3(18.0, 0.0, -17.0), Vector3(11.0, 19.0, 10.0), Color("#1e303b"))
	_add_box("TransitHub", Vector3(0.0, 0.0, -25.0), Vector3(18.0, 7.0, 5.0), Color("#26333b"))
	_add_trim("TowerNeonBand", Vector3(-19.0, 15.0, -14.35), Vector3(9.2, 0.35, 0.16), neon)
	_add_trim("ExchangeNeonBand", Vector3(18.0, 11.0, -11.85), Vector3(11.2, 0.35, 0.16), pink)
	_add_cylinder("AntennaOne", Vector3(-19.0, 0.0, -19.0), 0.35, 31.0, neon, true)
	_add_cylinder("AntennaTwo", Vector3(18.0, 0.0, -17.0), 0.28, 26.0, pink, true)


func _build_residential_district(region: Dictionary) -> void:
	var plaster := Color(String(region.get("wall_color", "#555143")))
	var green := Color(String(region.get("accent_color", "#8d985a")))
	var warm := Color(String(region.get("light_color", "#c6a779")))
	for index in range(5):
		var x := -22.0 + float(index) * 11.0
		var z := -21.0 if index % 2 == 0 else -12.0
		_add_box("House_%02d" % index, Vector3(x, 0.0, z), Vector3(7.0, 5.5, 7.0), plaster.darkened(0.08 * float(index)))
		_add_trim("HouseWindow_%02d" % index, Vector3(x, 2.5, z + 3.6), Vector3(1.5, 1.3, 0.15), warm)
		_add_box("GardenWall_%02d" % index, Vector3(x, 0.0, z + 6.0), Vector3(7.5, 1.0, 0.35), green)
	_add_cylinder("OldOakTrunk", Vector3(0.0, 0.0, -2.0), 1.4, 8.0, Color("#554434"))
	_add_cylinder("OldOakCanopy", Vector3(0.0, 8.0, -2.0), 4.5, 5.0, green, true)


func _build_industrial_district(region: Dictionary) -> void:
	var steel := Color(String(region.get("wall_color", "#494d50")))
	var orange := Color(String(region.get("accent_color", "#d06b32")))
	var amber := Color(String(region.get("light_color", "#e3bb65")))
	_add_box("IronBlackFactory", Vector3(0.0, 0.0, -22.0), Vector3(19.0, 10.0, 12.0), steel)
	_add_box("LoadingBayWest", Vector3(-20.0, 0.0, -13.0), Vector3(8.0, 7.0, 8.0), Color("#3b4145"))
	_add_box("LoadingBayEast", Vector3(20.0, 0.0, -13.0), Vector3(8.0, 7.0, 8.0), Color("#3b4145"))
	for index in range(3):
		var x := -7.0 + float(index) * 7.0
		_add_cylinder("Smokestack_%02d" % index, Vector3(x, 0.0, -25.0), 1.2, 19.0 + float(index % 2) * 3.0, steel)
		_add_trim("StackWarningBand_%02d" % index, Vector3(x, 8.0, -23.7), Vector3(2.5, 0.35, 0.2), orange)
	_add_box("HotConveyor", Vector3(0.0, 0.0, 13.0), Vector3(17.0, 1.4, 2.0), orange, true)
	_add_cylinder("PressureTank", Vector3(22.0, 0.0, 13.0), 2.0, 8.0, amber)


func _build_supernatural_territory(region: Dictionary) -> void:
	var obsidian := Color(String(region.get("wall_color", "#30243f")))
	var violet := Color(String(region.get("accent_color", "#9d4be0")))
	var teal := Color(String(region.get("light_color", "#55c7c1")))
	_add_box("VeilAltar", Vector3(0.0, 0.0, -22.0), Vector3(12.0, 3.0, 8.0), obsidian)
	_add_cylinder("RiftPillarWest", Vector3(-17.0, 0.0, -12.0), 1.8, 22.0, violet, true)
	_add_cylinder("RiftPillarEast", Vector3(17.0, 0.0, -12.0), 1.8, 22.0, teal, true)
	_add_cylinder("ObsidianMonolithWest", Vector3(-23.0, 0.0, 10.0), 1.5, 15.0, obsidian)
	_add_cylinder("ObsidianMonolithEast", Vector3(23.0, 0.0, 10.0), 1.5, 18.0, obsidian)
	_add_trim("RiftHorizon", Vector3(0.0, 5.5, -27.0), Vector3(18.0, 0.28, 0.3), violet)
	_add_trim("VeilPulse", Vector3(0.0, 1.8, -17.6), Vector3(8.0, 0.35, 0.25), teal)
