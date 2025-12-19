extends Area2D

var tile_size = 32
@onready var ray = $RayCast2D
@onready var tilemap = get_tree().get_first_node_in_group("tilemap")
@onready var deathSound = $DeathSound
@onready var levelSound = $LevelCompleteSound


signal player_moved

var animation_speed = 3
var moving = false
var bump = false
var inputs = {
	"up" = Vector2.UP,
	"down" = Vector2.DOWN,
	"left" = Vector2.LEFT,
	"right" = Vector2.RIGHT
}

func _ready() -> void:
	add_to_group("player")
	position = position.snapped(Vector2.ONE * tile_size)
	position += Vector2.ONE * tile_size/2
	#print(game_manager.deaths)

func _unhandled_input(event):
	if (moving == true):
		return
	else:
		for dir in inputs.keys():
			if event.is_action_pressed(dir):
				game_manager.add_move()
				move(dir)


func check_tile():
	var tile_pos: Vector2i = tilemap.local_to_map(tilemap.to_local(global_position))
	
	#print("Posición del tile: ", tile_pos)
	
	var tile_data: TileData = tilemap.get_cell_tile_data(tile_pos)
	
	if tile_data:
		#print("Tile data encontrado")
		var tipo_tile = tile_data.get_custom_data("tipo")
		#print("Valor del custom data 'tipo': ", tipo_tile)
		
		if tipo_tile == null or tipo_tile == "":
			return tipo_tile
		
		match tipo_tile:
			"mala":
				game_manager.death()
				deathSound.play()
				game_manager.reload_current_scene()
			"move_up":
				return tipo_tile
			"move_down":
				return tipo_tile
			"move_left":
				return tipo_tile
			"move_right":
				return tipo_tile
			"stop":
				bump = true
				return tipo_tile
			
	#else:
		#print("No se encontró tile data en la posición")

func move(dir):
	player_moved.emit()
	bump = false
	moving = true
	var tile = ""
	while bump == false:
		ray.target_position = inputs[dir] * tile_size
		#ray.rotation = inputs[dir].angle()
		ray.force_raycast_update()
		play_animation()
		#print(ray.rotation)
		if !ray.is_colliding():
			var tween = create_tween()
			tween.tween_property(self, "position", position + inputs[dir] * tile_size, 1.0/animation_speed).set_trans(Tween.TRANS_SINE)
			await tween.finished
			tile = check_tile()
			if(tile == "move_right"):
				dir = "right"
			elif(tile == "move_left"):
				dir = "left"
			elif(tile == "move_up"):
				dir = "up"
			elif(tile == "move_down"):
				dir = "down"
			elif tile == "stop":
				break
		else:
			bump = true
			moving = false
			play_animation()
	moving = false
	play_animation()

func play_animation():
	if (moving == true):
		$AnimatedSprite2D.play("idle")
	else:
		$AnimatedSprite2D.stop()
