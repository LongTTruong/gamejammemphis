extends Node


signal item_equipped ## Emitted when an item is placed in the slot.

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var item1 = %PlayerInventory.create_and_add_item("item_1")
	var item2 = %PlayerInventory.create_and_add_item("item_2")
	hide_backpack()
	%ItemSlot1.equip(item2)
	
func show_backpack() -> void:
	%BackpackWrapper.visible = true

func hide_backpack() -> void:
	%BackpackWrapper.visible = false
	
func is_backpack_visible() -> bool:
	return %BackpackWrapper.visible
	
func item_equipped_fr_no_cap_bussin() -> void:
	var item = %ItemSlot1.get_item()
	item_equipped.emit(item)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_item_slot_1_item_equipped() -> void:
	pass # Replace with function body.
