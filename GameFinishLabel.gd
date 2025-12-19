extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	text = "¡Escapaste de la mazmorra! \n Te ha costado " + var_to_str(game_manager.moves_total) + " movimientos \n" + "Veces que has muerto: " + var_to_str(game_manager.deaths)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
