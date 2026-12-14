class_name PauseState
extends Node

@export var player: Node
@export var pause_ui: Node
@export var state_machine: Node
@export var thought_ui: Node

func enter(_data = null):
	player.disable_control()
	pause_ui.visible = true
	thought_ui.visible = false
	print("Вошёл в паузу")

func exit():
	player.enable_control()
	pause_ui.visible = false
	print("Вышел из паузы")

func handle_input(event):	
	if event.is_action_pressed("ui_cancel"):
		state_machine.change_state($"../ExploreState")
