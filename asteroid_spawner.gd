extends Marker2D

@export var asteroids: Array[PackedScene]
@export var min_y: float = 30
@export var max_y: float = 620

func _ready() -> void:
	spawn()

func spawn() -> void:
	var asteroide_escena = asteroids[randi() % asteroids.size()]
	var asteroide = asteroide_escena.instantiate()
	asteroide.position = Vector2(position.x, randf_range(min_y, max_y))
	get_parent().add_child.call_deferred(asteroide)

func _on_timer_timeout() -> void:
	spawn()
