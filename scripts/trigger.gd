extends Node3D
class_name TriggerObject

@export var trigger_name: String
@export var hint_text := "Взаимодействовать"
@export var max_distance := 2.5
@export var look_at_point: NodePath

@export_range(1, 4) var nums_of_buttons := 1
@export var choices_array: Array[String] = []

@onready var choice_ui: CanvasItem = $ChoiceUI
@onready var buttons: Array[Button] = [
	$ChoiceUI/VBoxContainer/ChoicesContainer/C1,
	$ChoiceUI/VBoxContainer/ChoicesContainer/C2,
	$ChoiceUI/VBoxContainer/ChoicesContainer/C3,
	$ChoiceUI/VBoxContainer/ChoicesContainer/C4
]

var _player: Node = null

func _ready():
	choice_ui.visible = false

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
	choice_ui.visible = true

	if look_at_point and player.has_method("start_interaction"):
		player.start_interaction(get_node(look_at_point).global_position)

func finish_interaction():
	choice_ui.visible = false
	if _player and _player.has_method("end_interaction"):
		_player.end_interaction()
	_player = null
	
func _on_choice_pressed(index: int):
	if trigger_name:
		get_tree().root.get_node("Main").use_trigger(trigger_name, index + 1)
	finish_interaction()
