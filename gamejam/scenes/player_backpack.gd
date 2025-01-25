extends Control


signal item_equipped

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var item1 = %PlayerInventory.get_item_with_prototype_id("straw1")
	hide_backpack()
	%ItemSlot1.equip(item1)
	
func show_backpack() -> void:
	%BackpackWrapper.visible = true

func hide_backpack() -> void:
	%BackpackWrapper.visible = false
	
func is_backpack_visible() -> bool:
	return %BackpackWrapper.visible

func change_weapon(itemID: String):
	var item = %PlayerInventory.get_item_with_prototype_id(itemID)
	%PlayerInventory.add_item(%ItemSlot1.get_item())
	%ItemSlot1.equip(item)
	
func get_current_weapon() -> String:
	var item = %ItemSlot1.get_item()
	
	return item.get_prototype().get_id()

func _on_item_slot_1_item_equipped() -> void:
	item_equipped.emit(%ItemSlot1.get_item())
