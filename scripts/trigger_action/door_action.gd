class_name DoorAction
extends Resource


func execute(trigger, choice: int, player):
	if choice != 0:
		return ""
	if not player.has_item("Ключ"):
		return "Ключа нет в инвентаре."
	var door: Node = null
	if trigger.has_node("../../Door"):
		door = trigger.get_node("../../Door")
	if door and door.has_method("open_door"):
		door.open_door()
	player.remove_from_inventory("Ключ")
	return ""
