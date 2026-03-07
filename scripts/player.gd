extends CharacterBody3D

@export var SPEED: float = 5.0
@export var JUMP_VELOCITY: float = 4.5
@export var sensivity: float  = 0.003

@onready var camera: Camera3D = $Camera3D
@onready var ray: RayCast3D = $Camera3D/InteractRay
@onready var hint_label: Label = $Hint

var is_moving: bool = true  # Булевая переменная: true — может двигаться/смотреть вокруг

func _ready():
	# захват мыши по умолчанию
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event):
	# вращение только когда разрешено движение/осмотр
	if event is InputEventMouseMotion and is_moving:
		rotate_y(-event.relative.x * sensivity)
		camera.rotate_x(-event.relative.y * sensivity)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-60), deg_to_rad(70))

func _process(delta: float):
	# escape переключает состояние (можно убрать/изменить по логике)
	if Input.is_action_just_pressed("ui_cancel"):
		is_moving = not is_moving

	# Устанавливаем mouse mode в соответствии с is_moving
	if is_moving:
		# захваченный курсор при управлении
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	else:
		# видимый курсор во время взаимодействия/диалога
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	update_interaction_hint()
	
	if is_moving and Input.is_action_just_pressed("ui_accept"):
		if current_trigger:
			current_trigger.interact(self)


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

func start_interaction(global_target: Vector3) -> void:
	# Вызывается триггером при нажатии кнопки взаимодействия
	is_moving = false
	# Курсор видимый; _process уже устанавливает mouse_mode в соответствии с is_moving,
	# но на всякий случай можно явно задать:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

	# Здесь можно запустить анимацию камеры/переход в фиксированную позицию или послать сигнал
	look_at_point(global_target)

func end_interaction() -> void:
	# Вызывается, чтобы вернуть управление игроку (после диалога/мини-игры)
	is_moving = true
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func look_at_point(global_target: Vector3, duration: float = 0.6) -> void:
	var cam_pos: Vector3 = camera.global_transform.origin
	var dir: Vector3 = global_target - cam_pos
	var dist_h = sqrt(dir.x * dir.x + dir.z * dir.z)
	if dist_h == 0:
		return
	var desired_yaw: float = atan2(-dir.x, -dir.z)
	var current_yaw: float = rotation.y
	var desired_pitch: float = atan2(dir.y, dist_h)
	desired_pitch = clamp(desired_pitch, deg_to_rad(-60), deg_to_rad(70))
	var t = create_tween()
	t.set_parallel(true)
	t.tween_property(self, "rotation:y", desired_yaw, duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	t.tween_property(camera, "rotation:x", desired_pitch, duration).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	t.set_parallel(false)

var current_trigger: Node = null

func update_interaction_hint():
	hint_label.visible = false
	current_trigger = null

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
