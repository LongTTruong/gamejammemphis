extends CharacterBody3D

var player = null
var gravity := 0.0

@export var SPEED = 3.0
@export var player_path : NodePath

@onready var nav_agent = $NavigationAgent3D
@onready var animation_player = $AnimationPlayer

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
