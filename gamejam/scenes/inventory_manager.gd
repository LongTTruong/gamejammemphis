extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:	
	var item1 = %PlayerInventory.create_and_add_item('item1')
	var item2 = %PlayerInventory.create_and_add_item('item_2')
	
	%ItemSlot1.equip(item1)
	%ItemSlot2.equip(item2)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
