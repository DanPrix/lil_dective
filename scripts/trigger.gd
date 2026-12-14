extends Node3D
class_name TriggerObject

@export var action: Resource
@export var hint_text := "Взаимодействовать"
@export var max_distance := 2.5
@export var look_at_point: NodePath
@export var move_to_point: NodePath

@export_range(1, 4) var nums_of_buttons := 1
@export var choices_array: Array[String] = []

@onready var main_tree = get_tree().root

@onready var choice_ui: Container = main_tree.get_node("Main/UI/ChoiceUI")
@onready var buttons: Array[Button] = [
	main_tree.get_node("Main/UI/ChoiceUI/VBC/ChoicesContainer/C1"),
	main_tree.get_node("Main/UI/ChoiceUI/VBC/ChoicesContainer/C2"),
	main_tree.get_node("Main/UI/ChoiceUI/VBC/ChoicesContainer/C3"),
	main_tree.get_node("Main/UI/ChoiceUI/VBC/ChoicesContainer/C4"),
]
@onready var collision_shape: CollisionShape3D = $StaticBody3D/CollisionShape3D

var _player: Node = null

signal choice_done(message:String)

func ui_upd():
	for i in range(buttons.size()):
		if i < nums_of_buttons:
			buttons[i].visible = true
			buttons[i].text = choices_array[i]
		else:
			buttons[i].visible = false
	for i in range(nums_of_buttons):
		buttons[i].pressed.connect(_on_choice_pressed.bind(i))

# === API ДЛЯ PLAYER ===

func get_hint() -> String:
	return hint_text

func interact(player: Node):
	_player = player
	ui_upd()
	choice_ui.visible = true

	if look_at_point and move_to_point and player.has_method("start_interaction"):
		player.start_interaction(get_node(look_at_point).global_position, 
		get_node(move_to_point).global_position)

# === ------------- ===

func finish_interaction():
	collision_shape.disabled = true

func cancel_interaction():
	for i in range(nums_of_buttons):
		if buttons[i] and buttons[i].pressed.is_connected(_on_choice_pressed.bind(i)):
			buttons[i].pressed.disconnect(_on_choice_pressed.bind(i))
	choice_ui.visible = false
	_player = null

func apply_choice(choice: int, player):
	if action:
		return action.execute(self, choice, player)

func _on_choice_pressed(choice: int):
	var message = apply_choice(choice, _player)
	emit_signal("choice_done", message)
