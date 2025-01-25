extends CanvasLayer


var score = 0

func _on_health_updated(health):
	$Health.text = str(health) + "%"
	


func _on_enemyflying_on_destroyed() -> void:
	score = score + 1
	$Score.text = str(score) + "/4"
