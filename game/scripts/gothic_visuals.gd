extends RefCounted
class_name VampireGothicVisuals


static func night_environment() -> Environment:
	var environment := Environment.new()
	var sky := Sky.new()
	var sky_material := ProceduralSkyMaterial.new()
	sky_material.sky_top_color = Color("#090d19")
	sky_material.sky_horizon_color = Color("#3d303a")
	sky_material.ground_bottom_color = Color("#08090f")
	sky_material.ground_horizon_color = Color("#17151d")
	sky_material.sun_angle_max = 8.0
	sky_material.sun_curve = 0.18
	sky.sky_material = sky_material
	environment.background_mode = Environment.BG_SKY
	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color("#8490ad")
	environment.ambient_light_energy = 0.42
	environment.reflected_light_source = Environment.REFLECTION_SOURCE_BG
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	environment.tonemap_exposure = 0.92
	environment.fog_enabled = true
	environment.fog_light_color = Color("#252b3b")
	environment.fog_light_energy = 0.72
	environment.fog_density = 0.012
	environment.fog_depth_begin = 15.0
	environment.fog_depth_end = 76.0
	environment.fog_depth_curve = 1.25
	environment.glow_enabled = true
	environment.glow_intensity = 0.38
	environment.glow_strength = 0.62
	environment.glow_bloom = 0.08
	environment.adjustment_enabled = true
	environment.adjustment_brightness = 0.96
	environment.adjustment_contrast = 1.12
	environment.adjustment_saturation = 0.82
	return environment


static func cobblestone_material(base_color: Color) -> ShaderMaterial:
	var shader := Shader.new()
	shader.code = """
shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;
uniform vec4 base_color : source_color = vec4(0.12, 0.13, 0.16, 1.0);
varying vec3 world_position;
float hash21(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}
void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}
void fragment() {
	vec2 grid = world_position.xz * 0.78;
	vec2 cell = floor(grid);
	vec2 local = fract(grid);
	float row_offset = mod(cell.y, 2.0) * 0.5;
	local.x = fract(local.x + row_offset);
	float edge = min(min(local.x, 1.0 - local.x), min(local.y, 1.0 - local.y));
	float mortar = 1.0 - smoothstep(0.018, 0.065, edge);
	float seed = hash21(cell);
	float grain = hash21(floor(world_position.xz * 17.0));
	float chips = smoothstep(0.77, 0.94, grain) * 0.12;
	float variation = 0.78 + seed * 0.28 + (grain - 0.5) * 0.11;
	vec3 stone = base_color.rgb * variation;
	stone *= 1.0 - chips;
	stone = mix(stone, stone * 0.25, mortar);
	ALBEDO = stone;
	ROUGHNESS = mix(0.92, 0.34, (1.0 - mortar) * 0.12);
	METALLIC = 0.0;
}
"""
	var material := ShaderMaterial.new()
	material.shader = shader
	material.set_shader_parameter("base_color", base_color)
	return material


static func stone_material(base_color: Color) -> ShaderMaterial:
	var shader := Shader.new()
	shader.code = """
shader_type spatial;
render_mode diffuse_burley, specular_schlick_ggx;
uniform vec4 base_color : source_color = vec4(0.23, 0.22, 0.24, 1.0);
uniform float block_scale = 0.62;
varying vec3 world_position;
float hash21(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}
void vertex() {
	world_position = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}
void fragment() {
	vec3 p = world_position * block_scale;
	vec3 n = abs(normalize(NORMAL));
	n /= max(n.x + n.y + n.z, 0.0001);
	vec2 uv = p.yz * n.x + p.xz * n.y + p.xy * n.z;
	vec2 grid = uv * 1.15;
	vec2 cell = floor(grid);
	vec2 local = fract(grid);
	float row_offset = mod(cell.y, 2.0) * 0.5;
	local.x = fract(local.x + row_offset);
	float edge = min(min(local.x, 1.0-local.x), min(local.y, 1.0-local.y));
	float mortar = 1.0 - smoothstep(0.025, 0.075, edge);
	float grain = hash21(floor(uv * 18.0));
	float stain = sin(uv.x * 2.3 + uv.y * 1.7) * 0.035;
	float variation = 0.72 + hash21(cell) * 0.30 + (grain - 0.5) * 0.13 + stain;
	vec3 stone = base_color.rgb * variation;
	stone = mix(stone, stone * 0.28, mortar);
	ALBEDO = stone;
	ROUGHNESS = 0.91 - grain * 0.08;
}
"""
	var material := ShaderMaterial.new()
	material.shader = shader
	material.set_shader_parameter("base_color", base_color)
	return material


static func metal_material(color: Color = Color("#29272a")) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.metallic = 0.76
	material.roughness = 0.43
	return material


static func emissive_material(color: Color, energy: float = 1.4) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.emission_enabled = true
	material.emission = color
	material.emission_energy_multiplier = energy
	material.roughness = 0.28
	return material


static func cloth_material(color: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 0.94
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	return material


static func add_box(
	parent: Node3D,
	node_name: String,
	center: Vector3,
	size: Vector3,
	material: Material,
	with_collision: bool = false
) -> Node3D:
	if with_collision:
		var body := StaticBody3D.new()
		body.name = node_name
		body.position = center
		var shape := BoxShape3D.new()
		shape.size = size
		var collision := CollisionShape3D.new()
		collision.shape = shape
		body.add_child(collision)
		var visual := MeshInstance3D.new()
		visual.name = "Visual"
		var mesh := BoxMesh.new()
		mesh.size = size
		visual.mesh = mesh
		visual.material_override = material
		body.add_child(visual)
		parent.add_child(body)
		return body
	var instance := MeshInstance3D.new()
	instance.name = node_name
	var mesh := BoxMesh.new()
	mesh.size = size
	instance.mesh = mesh
	instance.position = center
	instance.material_override = material
	parent.add_child(instance)
	return instance


static func add_sphere(
	parent: Node3D,
	node_name: String,
	center: Vector3,
	radius: float,
	material: Material,
	scale: Vector3 = Vector3.ONE
) -> MeshInstance3D:
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = mesh
	instance.position = center
	instance.scale = scale
	instance.material_override = material
	parent.add_child(instance)
	return instance


static func add_cylinder(
	parent: Node3D,
	node_name: String,
	center: Vector3,
	radius: float,
	height: float,
	material: Material,
	radial_segments: int = 16
) -> MeshInstance3D:
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius * 0.94
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = radial_segments
	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = mesh
	instance.position = center
	instance.material_override = material
	parent.add_child(instance)
	return instance


static func add_cone(
	parent: Node3D,
	node_name: String,
	center: Vector3,
	radius: float,
	height: float,
	material: Material
) -> MeshInstance3D:
	var mesh := CylinderMesh.new()
	mesh.top_radius = 0.0
	mesh.bottom_radius = radius
	mesh.height = height
	mesh.radial_segments = 12
	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = mesh
	instance.position = center
	instance.material_override = material
	parent.add_child(instance)
	return instance


static func add_arch(
	parent: Node3D,
	node_name: String,
	center: Vector3,
	width: float,
	height: float,
	depth: float,
	material: Material,
	thickness: float = 0.34
) -> void:
	add_box(parent, node_name + "_LeftPier",
		center + Vector3(-width * 0.5 + thickness * 0.5, height * 0.31, 0.0),
		Vector3(thickness, height * 0.62, depth), material)
	add_box(parent, node_name + "_RightPier",
		center + Vector3(width * 0.5 - thickness * 0.5, height * 0.31, 0.0),
		Vector3(thickness, height * 0.62, depth), material)
	var spring_height := height * 0.62
	var segment_count := 5
	for side in [-1.0, 1.0]:
		for index in range(segment_count):
			var t0 := float(index) / float(segment_count)
			var t1 := float(index + 1) / float(segment_count)
			var x0 := width * 0.5 * t0
			var x1 := width * 0.5 * t1
			var y0 := spring_height + (height - spring_height) * sin(t0 * PI * 0.5)
			var y1 := spring_height + (height - spring_height) * sin(t1 * PI * 0.5)
			var midpoint := Vector2((x0 + x1) * 0.5, (y0 + y1) * 0.5)
			var tangent := Vector2(x1 - x0, y1 - y0)
			var block := MeshInstance3D.new()
			block.name = "%s_ArchStone_%d_%d" % [node_name, int(side), index]
			var mesh := BoxMesh.new()
			mesh.size = Vector3(tangent.length() + 0.055, thickness, depth)
			block.mesh = mesh
			var slope: float = atan2(tangent.y, tangent.x) * (-side)
			block.position = center + Vector3(midpoint.x * side, midpoint.y, 0.0)
			block.rotation.z = slope
			block.material_override = material
			parent.add_child(block)
	add_box(parent, node_name + "_Keystone",
		center + Vector3(0.0, height - thickness * 0.35, 0.0),
		Vector3(thickness * 1.35, thickness * 1.25, depth * 1.08), material)


static func add_lancet_window(
	parent: Node3D,
	node_name: String,
	center: Vector3,
	width: float,
	height: float,
	front_z: float,
	frame_material: Material,
	glass_material: Material
) -> void:
	add_box(parent, node_name + "_Glass",
		Vector3(center.x, center.y + height * 0.39, front_z),
		Vector3(width * 0.58, height * 0.76, 0.07), glass_material)
	add_arch(parent, node_name + "_Frame",
		Vector3(center.x, center.y, front_z + 0.08),
		width, height, 0.23, frame_material, 0.18)
	add_box(parent, node_name + "_Mullion",
		Vector3(center.x, center.y + height * 0.38, front_z - 0.08),
		Vector3(0.085, height * 0.72, 0.045), frame_material)
	add_box(parent, node_name + "_Transom",
		Vector3(center.x, center.y + height * 0.35, front_z - 0.09),
		Vector3(width * 0.52, 0.07, 0.045), frame_material)


static func add_rose_window(
	parent: Node3D,
	node_name: String,
	center: Vector3,
	radius: float,
	front_z: float,
	stone: Material,
	glass: Material
) -> void:
	var disc := CylinderMesh.new()
	disc.top_radius = radius
	disc.bottom_radius = radius
	disc.height = 0.18
	disc.radial_segments = 32
	var backing := MeshInstance3D.new()
	backing.name = node_name + "_Backing"
	backing.mesh = disc
	backing.position = center + Vector3(0.0, 0.0, front_z)
	backing.rotation_degrees.x = 90.0
	backing.material_override = glass
	parent.add_child(backing)
	for index in range(8):
		var angle := TAU * float(index) / 8.0
		var spoke := MeshInstance3D.new()
		spoke.name = node_name + "_Tracery_%02d" % index
		var beam := BoxMesh.new()
		beam.size = Vector3(radius * 1.82, 0.085, 0.08)
		spoke.mesh = beam
		spoke.position = center + Vector3(cos(angle) * radius * 0.1, sin(angle) * radius * 0.1, front_z - 0.14)
		spoke.rotation_degrees = Vector3(0.0, 0.0, rad_to_deg(angle))
		spoke.material_override = stone
		parent.add_child(spoke)
	add_sphere(parent, node_name + "_CentralMedallion",
		center + Vector3(0.0, 0.0, front_z - 0.2), radius * 0.2, stone, Vector3(1.0, 1.0, 0.22))


static func add_tower(
	parent: Node3D,
	node_name: String,
	base_center: Vector3,
	radius: float,
	height: float,
	stone: Material,
	roof: Material,
	glass: Material
) -> void:
	add_cylinder(parent, node_name + "_Masonry",
		base_center + Vector3(0.0, height * 0.5, 0.0), radius, height, stone, 24)
	add_cylinder(parent, node_name + "_Cornice",
		base_center + Vector3(0.0, height * 0.87, 0.0), radius * 1.13, 0.34, roof, 24)
	add_cone(parent, node_name + "_Spire",
		base_center + Vector3(0.0, height + radius * 0.92, 0.0), radius * 1.13, radius * 1.85, roof)
	add_cylinder(parent, node_name + "_Finial",
		base_center + Vector3(0.0, height + radius * 1.9, 0.0), 0.075, radius * 0.6, roof, 8)
	for level in range(3):
		var y := base_center.y + height * (0.34 + float(level) * 0.19)
		var slit := add_box(parent, node_name + "_Slit_%d" % level,
			Vector3(base_center.x, y, base_center.z - radius - 0.035),
			Vector3(radius * 0.28, height * 0.105, 0.07), glass)
		slit.rotation.z = 0.0
	for side in [-1.0, 1.0]:
		add_cylinder(parent, node_name + "_Buttress_%d" % int(side),
			base_center + Vector3(side * radius * 0.83, height * 0.37, 0.0),
			radius * 0.19, height * 0.72, stone, 12)


static func add_street_lamp(parent: Node3D, node_name: String, ground_position: Vector3, include_light: bool = true) -> void:
	var iron := metal_material(Color("#211f23"))
	var gold := metal_material(Color("#72532d"))
	var glass := emissive_material(Color("#e6a968"), 1.15)
	add_cylinder(parent, node_name + "_Base",
		ground_position + Vector3(0.0, 0.18, 0.0), 0.34, 0.36, iron)
	add_cylinder(parent, node_name + "_Pole",
		ground_position + Vector3(0.0, 2.55, 0.0), 0.085, 4.5, iron, 10)
	add_cylinder(parent, node_name + "_Collar",
		ground_position + Vector3(0.0, 4.3, 0.0), 0.15, 0.18, gold, 10)
	add_box(parent, node_name + "_Arm",
		ground_position + Vector3(0.42, 4.55, 0.0), Vector3(0.9, 0.075, 0.075), iron)
	add_box(parent, node_name + "_LanternCage",
		ground_position + Vector3(0.8, 4.2, 0.0), Vector3(0.52, 0.64, 0.42), iron)
	add_box(parent, node_name + "_LanternGlass",
		ground_position + Vector3(0.8, 4.2, 0.0), Vector3(0.31, 0.45, 0.25), glass)
	add_cone(parent, node_name + "_LanternRoof",
		ground_position + Vector3(0.8, 4.62, 0.0), 0.38, 0.28, iron)
	if include_light:
		var light := OmniLight3D.new()
		light.name = node_name + "_WarmLight"
		light.position = ground_position + Vector3(0.8, 4.1, 0.0)
		light.light_color = Color("#e9a968")
		light.light_energy = 1.2
		light.omni_range = 10.0
		light.shadow_enabled = false
		parent.add_child(light)


static func add_banner(parent: Node3D, node_name: String, position: Vector3, color: Color) -> void:
	var iron := metal_material(Color("#29252a"))
	var cloth := cloth_material(color)
	add_cylinder(parent, node_name + "_Pole",
		position + Vector3(0.0, 2.1, 0.0), 0.055, 4.2, iron, 10)
	add_box(parent, node_name + "_Crossbar",
		position + Vector3(0.0, 3.9, 0.0), Vector3(1.35, 0.07, 0.07), iron)
	var plane := PlaneMesh.new()
	plane.size = Vector2(1.15, 1.65)
	var fabric := MeshInstance3D.new()
	fabric.name = node_name + "_Fabric"
	fabric.mesh = plane
	fabric.position = position + Vector3(0.0, 2.95, 0.05)
	fabric.rotation_degrees.x = 90.0
	fabric.material_override = cloth
	parent.add_child(fabric)
	add_box(parent, node_name + "_GoldHem",
		position + Vector3(0.0, 2.11, 0.0), Vector3(1.18, 0.07, 0.06), metal_material(Color("#9a7644")))


static func add_gravestone(parent: Node3D, node_name: String, position: Vector3, stone: Material, accent: Material) -> void:
	add_box(parent, node_name + "_Body",
		position + Vector3(0.0, 0.66, 0.0), Vector3(0.78, 1.3, 0.24), stone)
	add_sphere(parent, node_name + "_Crown",
		position + Vector3(0.0, 1.28, 0.0), 0.39, stone, Vector3(1.0, 0.5, 0.36))
	add_box(parent, node_name + "_Inscription",
		position + Vector3(0.0, 0.73, -0.135), Vector3(0.34, 0.045, 0.025), accent)
	add_box(parent, node_name + "_CrossVertical",
		position + Vector3(0.0, 1.0, -0.16), Vector3(0.055, 0.34, 0.035), accent)
	add_box(parent, node_name + "_CrossHorizontal",
		position + Vector3(0.0, 1.05, -0.16), Vector3(0.22, 0.055, 0.035), accent)


static func add_gothic_house(
	parent: Node3D,
	node_name: String,
	center: Vector3,
	width: float,
	depth: float,
	height: float,
	stone: Material,
	roof: Material,
	glass: Material
) -> void:
	add_box(parent, node_name + "_Structure",
		center + Vector3(0.0, height * 0.5, 0.0),
		Vector3(width, height, depth), stone, true)
	var front_z := center.z + depth * 0.5 + 0.13
	var floors := maxi(1, int(floor(height / 3.1)))
	for floor_index in range(floors):
		var y := center.y + 1.55 + float(floor_index) * 3.0
		if y > center.y + height - 1.0:
			continue
		for window_index in range(2):
			var x := center.x + (float(window_index) - 0.5) * width * 0.42
			add_lancet_window(parent, "%s_Window_%d_%d" % [node_name, floor_index, window_index],
				Vector3(x, y, 0.0), width * 0.25, 1.65, front_z, roof, glass)
	add_box(parent, node_name + "_Cornice",
		center + Vector3(0.0, height - 0.25, depth * 0.5 + 0.1),
		Vector3(width + 0.55, 0.35, 0.45), roof)
	add_box(parent, node_name + "_Balcony",
		center + Vector3(0.0, 1.15, depth * 0.5 + 0.85),
		Vector3(width * 0.64, 0.16, 1.15), roof)
	for side in [-1.0, 1.0]:
		add_cylinder(parent, node_name + "_Baluster_%d" % int(side),
			center + Vector3(side * width * 0.3, 1.6, depth * 0.5 + 1.18),
			0.055, 0.9, roof, 8)
	add_box(parent, node_name + "_BalconyRail",
		center + Vector3(0.0, 2.02, depth * 0.5 + 1.18),
		Vector3(width * 0.68, 0.07, 0.08), roof)
	add_box(parent, node_name + "_DoorRecess",
		center + Vector3(0.0, 1.15, depth * 0.5 + 0.14),
		Vector3(1.1, 2.3, 0.12), metal_material(Color("#201d23")))
	add_arch(parent, node_name + "_DoorArch",
		center + Vector3(0.0, 0.0, depth * 0.5 + 0.22), 1.4, 2.8, 0.25, roof, 0.2)
	var left_roof := add_box(parent, node_name + "_RoofLeft",
		center + Vector3(-width * 0.25, height + 0.7, 0.0),
		Vector3(width * 0.58, 0.5, depth + 0.7), roof)
	left_roof.rotation.z = deg_to_rad(32.0)
	var right_roof := add_box(parent, node_name + "_RoofRight",
		center + Vector3(width * 0.25, height + 0.7, 0.0),
		Vector3(width * 0.58, 0.5, depth + 0.7), roof)
	right_roof.rotation.z = deg_to_rad(-32.0)
	add_cone(parent, node_name + "_RoofFinial",
		center + Vector3(0.0, height + width * 0.12, 0.0), 0.18, 0.55, roof)
