extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _pressed() -> void:
	game_manager.level = 0
	game_manager.deaths = 0
	game_manager.moves = 0
	game_manager.moves_total = 0
	game_manager.goto_scene("res://scenes/Niveles/Nivel" + var_to_str(game_manager.level) + ".tscn")
