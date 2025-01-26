extends CharacterBody3D

var player = null
var gravity := 0.0
var health := 1000
var time := 0.0
var target_position: Vector3
var destroyed := false

signal on_destroyed

@export var SPEED = 3.0
@export var player_path : NodePath

@onready var nav_agent = $NavigationAgent3D
@onready var animation_player = $AnimationPlayer

@onready var raycast = $RayCast

func _ready():
	player = get_tree().get_first_node_in_group("player")
	animation_player.play("break_dance")
	# nav_agent.target_desired_distance = 0.1

func _physics_process(delta):
	# handle_gravity(delta)
	if player:
		look_at(player.global_transform.origin, Vector3.UP, true)
		rotate_y(deg_to_rad(rotation.y * SPEED))
		nav_agent.set_target_position(player.global_transform.origin)
		var next_path_location = nav_agent.get_next_path_position()
		var direction = (next_path_location - transform.origin).normalized()

		# Correct way to handle velocity with CharacterBody3D:
		velocity = direction * SPEED * delta
		move_and_collide(velocity)

func handle_gravity(delta):
	
	gravity += 20 * delta
	
	if gravity > 0 and is_on_floor():
		gravity = 0
		
func damage(amount):
	Audio.play("sounds/enemy_hurt.ogg")

	health -= amount

	if health <= 0 and !destroyed:
		destroy()
		
func destroy():
	Audio.play("sounds/Taco_Bell_Bong.ogg")

	destroyed = true
	on_destroyed.emit()
	queue_free()
	
#Do damage every .25 seconds if colliding
func _on_timer_timeout():
	raycast.force_raycast_update()
	
	if raycast.is_colliding():
		var collider = raycast.get_collider()

		if collider.is_in_group("player"):  # Raycast collides with player

			Audio.play("sounds/enemy_attack.ogg")

			collider.damage(5)  # Apply damage to player

func _on_map_changed(nav_map):
	print("Navigation map synchronized:", nav_map)
	# Perform your pathfinding now
	var start = Vector3(0, 0, 0)
	var end = Vector3(10, 0, 10)
	var path = NavigationServer3D.map_get_path(nav_map, start, end, true)
	print("Path:", path)
