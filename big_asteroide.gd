extends Area2D

@export var min_speed: float = 100
@export var max_speed: float = 400

var speed: float

func _ready() -> void:
	speed = randf_range(min_speed, max_speed)
	rotation = randf_range(0, PI * 2)

func _process(delta: float) -> void:
	position.x -= speed * delta


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("laser") or area.is_in_group("player"):
		area.queue_free()
		if area.is_in_group("laser"):
			var hud = get_tree().get_first_node_in_group("hud")
			if hud:
				hud.add_score(10)
				queue_free()
