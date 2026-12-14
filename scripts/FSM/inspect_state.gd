class_name InspectState
extends Node

@export var player: Node
@export var state_machine: Node
@export var thought_ui: Node
var current_trigger : Node

func enter(_data = null):
	player.disable_control()
	thought_ui.visible = false
	print("Вошёл в паузу")

func exit():
	player.enable_control()
	print("Вышел из паузы")

func handle_input(event):	
	if event.is_action_pressed("ui_cancel"):
		state_machine.change_state($"../ExploreState")
