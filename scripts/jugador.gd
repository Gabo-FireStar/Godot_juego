extends CharacterBody3D

@export var velocidad := 3.0

func _physics_process(delta):
	var entrada := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direccion := Vector3(entrada.x, 0.0, entrada.y)
	var camara := get_viewport().get_camera_3d()
	if camara:
		direccion = direccion.rotated(Vector3.UP, camara.global_rotation.y)
	velocity.x = direccion.x * velocidad
	velocity.z = direccion.z * velocidad
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		velocity.y = 0.0
	move_and_slide()
