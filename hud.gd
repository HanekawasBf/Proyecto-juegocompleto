extends CanvasLayer

@onready var score_label = $PanelContainer/HBoxContainer/Score
@onready var time_label = $PanelContainer/HBoxContainer/TimeLabel

var score: int = 0
var tiempo: float = 0.0
var activo: bool = true

func _process(delta: float) -> void:
	if activo:
		tiempo += delta
		time_label.text = "Tiempo: " + str(int(tiempo))

func add_score(puntos: int) -> void:
	score += puntos
	score_label.text = "Score: " + str(score)


func stop_timer() -> void:
	activo = false
