extends CharacterBody3D

@export var SPEED: float = 5.0
@export var sensitivity: float  = 0.003
@export var inventory_ui: Control

@onready var camera: Camera3D = $Camera3D
@onready var ray: RayCast3D = $Camera3D/InteractRay
@onready var hint_label: Label = $Hint

@onready var cone_icon = preload("res://cone.png") # текстура конуса

var is_moving: bool = true  # Булевая переменная: true — может двигаться/смотреть вокруг

var can_interact: bool = false # Переменная работы луча

var inventory: Array[String] # Массив для содержимого инвентаря

var current_trigger: Node = null # Текущий триггер

'''--- ФУНКЦИИ ---'''

func _unhandled_input(event):
	# вращение только когда разрешено движение/осмотр
	if event is InputEventMouseMotion and is_moving:
		rotate_y(-event.relative.x * sensitivity)
		camera.rotate_x(-event.relative.y * sensitivity)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-60), deg_to_rad(70))

func _process(delta: float):
	update_interaction_hint()
	
func _physics_process(delta: float) -> void:
	# гравитация
	if not is_on_floor():
		velocity += get_gravity() * delta

	# движение только если разрешено
	if is_moving:
		var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if direction != Vector3.ZERO:
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED 
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			velocity.z = move_toward(velocity.z, 0, SPEED)
	else:
		velocity.x = 0
		velocity.z = 0

	move_and_slide()

func start_interaction(global_target: Vector3, move_point: Vector3) -> void:
	# Здесь можно запустить анимацию камеры/переход в фиксированную позицию или послать сигнал
	look_and_move(global_target, move_point)

func look_and_move(global_target: Vector3, move_point: Vector3, duration: float = 0.6) -> void:
	var start_pos: Vector3 = global_transform.origin
	var end_pos: Vector3 = move_point

	var dir: Vector3 = global_target - end_pos
	var dist_h = sqrt(dir.x * dir.x + dir.z * dir.z)
	if dist_h == 0:
		return
	var desired_yaw: float = atan2(-dir.x, -dir.z)
	var desired_pitch: float = atan2(dir.y, dist_h)
	desired_pitch = clamp(desired_pitch, deg_to_rad(-60), deg_to_rad(70))
	
	var t = create_tween()
	
	t.set_trans(Tween.TRANS_SINE)
	t.set_ease(Tween.EASE_IN_OUT)

	t.tween_method(func(t):
		var new_pos = start_pos.lerp(end_pos, t)
		global_transform.origin = new_pos, 0.0, 1.0, duration)
	
	t.set_parallel(true)
	t.tween_property(self, "rotation:y", desired_yaw, duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	t.tween_property(camera, "rotation:x", desired_pitch, duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		
	t.set_parallel(false)

func update_interaction_hint():
	hint_label.visible = false
	current_trigger = null
	
	if not can_interact:
		return
	
	if not ray.is_colliding():
		return

	var collider = ray.get_collider()
	if not collider:
		return

	var trigger = collider.get_parent()
	if not trigger or not trigger.has_method("get_hint"):
		return

	var distance = ray.global_position.distance_to(ray.get_collision_point())
	if distance > trigger.max_distance:
		return

	hint_label.text = trigger.get_hint()
	hint_label.visible = true
	current_trigger = trigger

func add_to_inventory(item):
	inventory.append(item.name)
	var index = len(inventory)
	if inventory_ui and inventory_ui.has_method("add_new_item"):
		inventory_ui.add_new_item(item, index)

func has_item(item_name: String) -> bool:
	return inventory.has(item_name)

func remove_from_inventory(item_name: String) -> bool:
	if not inventory.has(item_name):
		return false
	inventory.erase(item_name)
	inventory_ui.remove_item_by_name(item_name)
	return true

func enable_control():
	is_moving = true
	can_interact = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func disable_control():
	is_moving = false
	can_interact = false
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
