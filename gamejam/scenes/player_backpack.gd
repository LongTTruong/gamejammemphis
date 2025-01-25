extends Node2D


signal item_equipped

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var item1 = %PlayerInventory.create_and_add_item("item_1")
	var item2 = %PlayerInventory.create_and_add_item("item_2")
	print(item1, item2)	
	hide_backpack()
	%ItemSlot1.equip(item1)
	
func show_backpack() -> void:
	%BackpackWrapper.visible = true

func hide_backpack() -> void:
	%BackpackWrapper.visible = false
	
func is_backpack_visible() -> bool:
	return %BackpackWrapper.visible


func _on_item_slot_1_item_equipped() -> void:
	item_equipped.emit(%ItemSlot1.get_item())
