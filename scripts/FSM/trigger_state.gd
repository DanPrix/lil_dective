class_name TriggerState
extends Node

@export var player: Node
@export var state_machine: Node
@export var timer: Node
@export var thought_ui: Node
var current_trigger : Node

func enter(_data = null):
	thought_ui.visible = false
	player.disable_control()
	print("Вошёл в состояние выбора")
	current_trigger = _data
	current_trigger.choice_done.connect(_on_choice_done)
	current_trigger.interact(player)

func exit():
	player.enable_control()
	if current_trigger and current_trigger.choice_done.is_connected(_on_choice_done):
		current_trigger.choice_done.disconnect(_on_choice_done)
	current_trigger.cancel_interaction()
	print("Вышел из состояния выбора")

func handle_input(event):
	if event.is_action_pressed("ui_cancel"):
		state_machine.change_state($"../ExploreState")

func _on_choice_done(message):
	if (message != null) and (message != ""):
		timer.set_thought(message, 3)
	state_machine.change_state($"../ExploreState")
	
