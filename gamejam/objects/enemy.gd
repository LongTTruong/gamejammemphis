extends CharacterBody3D

@export var player: Node3D

@onready var raycast = $RayCast
@onready var muzzle_a = $MuzzleA
@onready var muzzle_b = $MuzzleB

var health := 100
var time := 0.0
var target_position: Vector3
var destroyed := false

signal on_destroyed

@export var SPEED = 2.0
@export var player_path : NodePath

@onready var nav_agent = $NavigationAgent3D
@onready var animation_player = $AnimationPlayer

# When ready, save the initial position

func _ready():
	target_position = self.position
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	# handle_gravity(delta)
	if player:
		# Look at player
		self.look_at(player.position + Vector3(0, 0.5, 0), Vector3.UP, true)
		rotate_y(deg_to_rad(rotation.y * SPEED))

		var direction = (player.global_position - self.global_position).normalized()

		# Correct way to handle velocity with CharacterBody3D:
		velocity = direction * SPEED * delta
		move_and_collide(velocity)

# Take damage from player

func damage(amount):
	Audio.play("sounds/enemy_hurt.ogg")

	health -= amount

	if health <= 0 and !destroyed:
		destroy()

# Destroy the enemy when out of health

func destroy():
	Audio.play("sounds/Taco_Bell_Bong.ogg")

	destroyed = true
	on_destroyed.emit()
	queue_free()

# Shoot when timer hits 0

func _on_timer_timeout():
	raycast.force_raycast_update()

	if raycast.is_colliding():
		var collider = raycast.get_collider()

		if collider.is_in_group("player"):  # Raycast collides with player
			
			# Play muzzle flash animation(s)

			muzzle_a.frame = 0
			muzzle_a.play("default")
			muzzle_a.rotation_degrees.z = randf_range(-45, 45)

			muzzle_b.frame = 0
			muzzle_b.play("default")
			muzzle_b.rotation_degrees.z = randf_range(-45, 45)

			Audio.play("sounds/enemy_attack.ogg")

			collider.damage(5)  # Apply damage to player
