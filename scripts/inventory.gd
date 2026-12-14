extends MarginContainer

@onready var inventory_list: ItemList = $Panel/MarginContainer/InvetoryHBC/Inventory
@onready var lable_ui: Label = $Panel/MarginContainer/InvetoryHBC/Label
@onready var player: CharacterBody3D = $"../../Player"

func add_new_item(item, index:int):
	if inventory_list and item and item.icon:
		inventory_list.add_icon_item(item.icon)
	if inventory_list:
		inventory_list.set_item_metadata(index, item)

func remove_item_by_name(item_name: String) -> bool:
	var item_list: ItemList = inventory_list
	for i in range(item_list.item_count - 1, -1, -1):
		var item = item_list.get_item_metadata(i)
		if item and item.name == item_name:
			item_list.remove_item(i)
			return true
	return false

func _on_inventory_item_selected(index: int) -> void:
	var item = inventory_list.get_item_metadata(index)
	lable_ui.text = item.description
	
func clear_label():
	lable_ui.text = ""
