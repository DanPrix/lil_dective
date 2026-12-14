class_name ExploreState
extends Node

@export var player: Node
@export var state_machine: Node

func enter(_data = null):
	player.enable_control()
	print("Вошёл в состояние исследования")

func exit():
	player.disable_control()
	print("Вышел из состояния исследования")

func handle_input(event):
	if event.is_action_pressed("ui_inventory"):
		state_machine.change_state($"../InventoryState")
		
	if event.is_action_pressed("ui_cancel"):
		state_machine.change_state($"../PauseState")
		
	if event.is_action_pressed("ui_accept"):
		if player.current_trigger:
			state_machine.change_state($"../TriggerState", player.current_trigger)
