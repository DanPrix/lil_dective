extends Node3D

@export var r_obj: Node3D
@export var l_obj: Node3D
@export var coll_obj: Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func use_trigger(trigger, choice):
	if trigger == 'l':
		var pos = l_obj.get_position()
		if choice == 1:
			l_obj.set_position(Vector3(pos.x+1, pos.y, pos.z))
		elif choice == 2:
			l_obj.set_position(Vector3(pos.x-1, pos.y, pos.z))
		elif choice == 3:
			l_obj.set_position(Vector3(pos.x, pos.y+1, pos.z))
	elif trigger == 'r':
		var pos = r_obj.get_position()
		if choice == 1:
			r_obj.set_position(Vector3(pos.x+1, pos.y, pos.z))
		elif choice == 2:
			r_obj.set_position(Vector3(pos.x-1, pos.y, pos.z))
		elif choice == 3:
			r_obj.set_position(Vector3(pos.x, pos.y+1, pos.z))
	elif trigger == 'item':
		coll_obj.queue_free()
