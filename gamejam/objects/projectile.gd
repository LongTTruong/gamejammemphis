extends Area3D

@export var muzzle_velocity = 8
@export var direction : Vector3 = Vector3.ZERO
@export var damage : int


func _physics_process(delta):
	if direction != Vector3.ZERO:
		global_transform.origin += direction * muzzle_velocity * delta


func _on_timer_timeout() -> void:
	queue_free()

func _on_body_entered(body: Node3D) -> void:
	if body.has_method("damage"):
		body.damage(damage)
		Audio.play("sounds/squish.ogg")
#		erm kind of awkward bc of no hitscan we gotta figure this out
		#var impact = preload("res://objects/impact.tscn")
		#var impact_instance = impact.instantiate()
		#
		#impact_instance.play("shot")
		#
		#get_tree().root.add_child(impact_instance)
		#
		#impact_instance.position = body.position

		#impact_instance.look_at(camera.global_transform.origin, Vector3.UP, true) 
		queue_free()
		
	
