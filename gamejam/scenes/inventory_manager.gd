extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var item1 = %PlayerInventory.create_and_add_item("item_1")
	var item2 = %PlayerInventory.create_and_add_item("item_2")
	print(item1, item2)	

	%ItemSlot1.equip(item2)
	
func show_backpack() -> void:
	%BackpackWrapper.visible = true

func hide_backpack() -> void:
	%BackpackWrapper.visible = false
	
func is_backpack_visible() -> bool:
	return %BackpackWrapper.visible


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
