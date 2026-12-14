class_name InventoryState
extends Node

@export var player: Node
@export var inventory_ui: Node
@export var thought_ui: Node
@export var state_machine: Node

func enter(_data = null):
	player.disable_control()
	inventory_ui.visible = true
	thought_ui.visible = false
	print("Вошёл в состояние инвентаря")

func exit():
	player.enable_control()
	inventory_ui.visible = false
	inventory_ui.clear_label()
	print("Вышел из состояния инвентаря")

func handle_input(event):
	if event.is_action_pressed("ui_inventory"):
		state_machine.change_state($"../ExploreState")

	if event.is_action_pressed("ui_cancel"):
		state_machine.change_state($"../ExploreState")
