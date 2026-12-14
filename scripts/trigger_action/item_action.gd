class_name ItemAction
extends Resource

@export var item: Resource

func execute(trigger, choice, player):
	if choice == 0:
		player.add_to_inventory(item)
		trigger.queue_free()
	elif choice == 1:
		return item.description
