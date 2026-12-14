extends Node

@onready var thought_timer: Timer = $ThougtTimer
@onready var thought_ui: Control = $"../UI/ThoughtUI"
@onready var thought_label: Control = $"../UI/ThoughtUI/Label"


# Called when the node enters the scene tree for the first time.
func set_thought(message: String, duration: float):
	thought_label.text = message
	thought_ui.visible = true
	
	thought_timer.stop() # сброс предыдущего таймера
	thought_timer.wait_time = duration
	thought_timer.start()

func _on_thougt_timer_timeout() -> void:
	thought_ui.visible = false
