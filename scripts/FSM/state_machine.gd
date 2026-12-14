class_name StateMachine
extends Node

var current_state

func change_state(new_state, data = null):
	if current_state:
		current_state.exit()
	
	current_state = new_state
	
	if current_state:
		current_state.enter(data)

func _input(event):
	if current_state:
		current_state.handle_input(event)

func update(delta):
	if current_state:
		current_state.update(delta)
