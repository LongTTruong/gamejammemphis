extends CanvasModulate


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func modulate_visible(visible: bool) -> void:
	if (visible):
		self.visible = visible
		set_modulate(lerp(get_modulate(), Color(1,1,1,0), 0.9))
	else:
		self.visible = visible
			

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
