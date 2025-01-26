extends Node3D
#i love chatgpt
@export var chunk_size: int = 16
@export var chunk_scale: float = 2.0
@export var noise_scale: float = 0.1
@export var height_scale: float = 10.0
@export var seed: int = 42
@export var view_distance: int = 3
@export var tree_scene : PackedScene
@export var enemy : PackedScene
@export var cloud : PackedScene

var loaded_chunks = {}
var noise = FastNoiseLite.new()

func _ready():
	noise.seed = seed
	generate_chunk(Vector3.ZERO)

func generate_chunk(offset: Vector3):
	var mesh = generate_terrain_mesh(offset)
	var mesh_instance = MeshInstance3D.new()
	mesh_instance.mesh = mesh
	add_child(mesh_instance)
	
func _process(_delta):
	var player_pos = get_tree().current_scene.get_node("Player").global_position
	var chunk_pos = Vector3(
		floor(player_pos.x / (chunk_size * chunk_scale)),
		0,
		floor(player_pos.z / (chunk_size * chunk_scale))
	)
	
	update_chunks(chunk_pos)

func update_chunks(center_chunk: Vector3):
	for x in range(-view_distance, view_distance + 1):
		for z in range(-view_distance, view_distance + 1):
			var chunk_key = Vector3(center_chunk.x + x, 0, center_chunk.z + z)
			if not loaded_chunks.has(chunk_key):
				var offset = chunk_key * chunk_size * chunk_scale
				generate_chunk(offset)
				place_objects(offset)
				loaded_chunks[chunk_key] = true

func generate_terrain_mesh(offset: Vector3) -> ArrayMesh:
	var arrays = []
	var positions = PackedVector3Array()
	var normals = PackedVector3Array()
	var uvs = PackedVector2Array()
	var indices = PackedInt32Array()
	
	for x in range(chunk_size):
		for z in range(chunk_size):
			var world_x = offset.x + x * chunk_scale
			var world_z = offset.z + z * chunk_scale
			var height = noise.get_noise_2d(world_x * noise_scale, world_z * noise_scale) * height_scale
			positions.append(Vector3(world_x, height, world_z))
			normals.append(Vector3.UP)
			uvs.append(Vector2(x / chunk_size, z / chunk_size))

	for x in range(chunk_size - 1):
		for z in range(chunk_size - 1):
			var i = x * chunk_size + z
			indices.append(i)
			indices.append(i + 1)
			indices.append(i + chunk_size)

			indices.append(i + 1)
			indices.append(i + chunk_size + 1)
			indices.append(i + chunk_size)

	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = positions
	arrays[Mesh.ARRAY_NORMAL] = normals
	arrays[Mesh.ARRAY_TEX_UV] = uvs
	arrays[Mesh.ARRAY_INDEX] = indices

	var mesh = ArrayMesh.new()
	mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	return mesh


func place_objects(offset: Vector3):
	for x in range(chunk_size):
		for z in range(chunk_size):
			var world_x = offset.x + x * chunk_scale
			var world_z = offset.z + z * chunk_scale
			var height = noise.get_noise_2d(world_x * noise_scale, world_z * noise_scale) * height_scale

			# Random placement condition
			if randf() < 0.05:  # 5% chance to spawn
				var tree = tree_scene.instantiate()
				add_child(tree)
				tree.global_position = Vector3(world_x, height, world_z)
			if randf() < 0.01:
				var cloud = cloud.instantiate()
				add_child(cloud)
				cloud.global_position = Vector3(world_x, height* randf_range(-4,-7), world_z )
			if randf() < 0.001:
				var mob = enemy.instantiate()
				add_child(mob)
				mob.global_position = Vector3(world_x, height * randf_range(-1.0,-3.0), world_z)
				
func unload_chunks(center_chunk: Vector3):
	for chunk_key in loaded_chunks.keys():
		if chunk_key.distance_to(center_chunk) > view_distance:
			var chunk = loaded_chunks[chunk_key]
			chunk.queue_free()
			loaded_chunks.erase(chunk_key)
