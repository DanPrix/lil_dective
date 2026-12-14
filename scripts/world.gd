extends Node3D

@onready var state_machine: Node = $StateMachine

func _ready():
	state_machine.change_state($StateMachine/ExploreState)

#func use_trigger(trigger, choice):
	#if trigger == 'l':
		#var pos = l_obj.get_position()
		#if choice == 1:
			#l_obj.set_position(Vector3(pos.x+1, pos.y, pos.z))
		#elif choice == 2:
			#l_obj.set_position(Vector3(pos.x-1, pos.y, pos.z))
		#elif choice == 3:
			#l_obj.set_position(Vector3(pos.x, pos.y+1, pos.z))
	#elif trigger == 'r':
		#var pos = r_obj.get_position()
		#if choice == 1:
			#r_obj.set_position(Vector3(pos.x+1, pos.y, pos.z))
		#elif choice == 2:
			#r_obj.set_position(Vector3(pos.x-1, pos.y, pos.z))
		#elif choice == 3:
			#r_obj.set_position(Vector3(pos.x, pos.y+1, pos.z))
	#elif trigger == 'item':
		#coll_obj.queue_free()
		#player.add_to_inventory('cone')
