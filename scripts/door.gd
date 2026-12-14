class_name Door
extends StaticBody3D

@onready var mesh_instance: MeshInstance3D = $MeshInstance3D
@onready var collision: CollisionShape3D = $CollisionShape3D

var is_open: bool = false

func open_door():
	if is_open:
		return
	is_open = true
	var t := create_tween()
	t.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	t.tween_property(self, "rotation:y", deg_to_rad(90), 0.6)

func close_door():
	if not is_open:
		return
	is_open = false
	var t := create_tween()
	t.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	t.tween_property(self, "rotation:y", 0.0, 0.6)

func toggle_door():
	if is_open:
		close_door()
	else:
		open_door()
