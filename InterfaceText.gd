extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = process_stats()

func process_stats():
	return "Movimientos: " + var_to_str(game_manager.moves) + "\n" + "Movimientos totales: " + var_to_str(game_manager.moves_total) + "\n" + "Muertes: " + var_to_str(game_manager.deaths)
