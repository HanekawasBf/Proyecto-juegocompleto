extends CharacterBody2D

@export var speed: float = 300
@export var laser_escena: PackedScene

func _physics_process(delta: float) -> void:
	var dir_y = Input.get_axis("up", "down")
	var dir_x = Input.get_axis("left", "right")
	velocity.y = dir_y * speed
	velocity.x = dir_x * speed
	move_and_slide()
	position.x = clamp(position.x, 0, 1152)
	position.y = clamp(position.y, 0, 648)

	if Input.is_action_just_pressed("shoot"):
		create_laser()

func create_laser() -> void:
	var laser = laser_escena.instantiate()
	laser.position = position + Vector2(50, 0)
	add_sibling(laser)


func _on_detection_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("asteroids"):
		var hud = get_tree().get_first_node_in_group("hud")
		if hud:
			hud.stop_timer()
			queue_free()
