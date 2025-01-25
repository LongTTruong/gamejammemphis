extends CharacterBody3D

var player = null
var gravity := 0.0

const SPEED = 4.0

@export var player_path : NodePath

@onready var nav_agent = $NavigationAgent3D

func _ready():
	player = get_tree().get_first_node_in_group("player")
	nav_agent.target_desired_distance = 0.1

func _physics_process(delta):
	handle_gravity(delta)
	if player:
		nav_agent.target_position = player.global_position
		var next_path_location = nav_agent.get_next_path_position()
		var direction = (next_path_location - global_position).normalized()

		# Correct way to handle velocity with CharacterBody3D:
		velocity = direction * SPEED
		move_and_slide()

func handle_gravity(delta):
	
	gravity += 20 * delta
	
	if gravity > 0 and is_on_floor():
		gravity = 0
