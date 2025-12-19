extends Area2D


func _ready() -> void:
	area_entered.connect(_on_body_entered)

func _on_body_entered(area):
	print(area.name)
	if area.name == "Area2D":
		print("ganiasti")
		game_manager.level += 1
		game_manager.level_finished()
		game_manager.goto_scene("res://scenes/Niveles/Nivel" + var_to_str(game_manager.level) + ".tscn")
