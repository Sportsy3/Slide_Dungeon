extends Area2D
var tile_size = 32
@onready var ray = $RayCast2D
@onready var tilemap = get_tree().get_first_node_in_group("tilemap")
@onready var player = get_tree().get_first_node_in_group("player")
var animation_speed = 3
var moving = false
var move_up = true  # Controla si el próximo movimiento es arriba o abajo

func _ready() -> void:
	position = position.snapped(Vector2.ONE * tile_size)
	position += Vector2.ONE * tile_size/2
	if player:
		player.player_moved.connect(_on_player_moved)

func _on_player_moved():
	if moving:
		return
	
	if move_up:
		move_enemy(Vector2.UP)
	else:
		move_enemy(Vector2.DOWN)
	
	# Alternar dirección para el próximo input
	move_up = !move_up

func move_enemy(direction):
	moving = true
	
	# Verificar si puede moverse en esa dirección
	ray.target_position = direction * tile_size
	ray.force_raycast_update()
	
	if !ray.is_colliding():
		var tween = create_tween()
		tween.tween_property(self, "position", position + direction * tile_size, 1.0/animation_speed).set_trans(Tween.TRANS_SINE)
		await tween.finished
	
	moving = false
