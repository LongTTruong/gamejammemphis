extends Area3D

@export var g = Vector3.DOWN * 20
@export var muzzle_velocity = 25
var velocity = Vector3.ZERO


func _physics_process(delta):
	velocity += g * delta
	look_at(transform.origin + velocity.normalized(), Vector3.UP)
	transform.origin += velocity * delta

func _on_projectile_body_entered(body: Node3D) -> void:
	if body.is_in_group("hitbox"):
		emit_signal("damage", transform.origin)
		body.queue_free()


func _on_timer_timeout() -> void:
	queue_free()
