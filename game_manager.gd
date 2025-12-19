extends Node

var deathSound: AudioStreamPlayer
var levelSound: AudioStreamPlayer
var moves = 0
var moves_total = 0
var orbs = 0
var deaths = 0
var level = 0
var current_scene = null

func manage_music():
	if current_scene.scene_file_path == "res://scenes/Niveles/Nivel0.tscn" || current_scene.scene_file_path == "res://scenes/Niveles/Nivel6.tscn":
		Music.stop()
	else:
		Music.play()

func _ready():
	# Crear los AudioStreamPlayer
	deathSound = AudioStreamPlayer.new()
	levelSound = AudioStreamPlayer.new()
	
	# Cargar los sonidos
	deathSound.stream = preload("res://Sounds/8-bit-explosion1wav-14656.mp3")
	levelSound.stream = preload("res://Sounds/beep3-98810.mp3")
	
	
	# Agregar como hijos
	add_child(deathSound)
	add_child(levelSound)
	var root = get_tree().root
	# Using a negative index counts from the end, so this gets the last child node of `root`.
	current_scene = root.get_child(-1)

func level_finished():
	levelSound.play()
	moves_total += moves
	moves = 0

func add_move():
	moves += 1

func death():
	deathSound.play()
	moves = 0
	deaths += 1

func reload_current_scene():
	if current_scene:
		var scene_path = current_scene.scene_file_path
		goto_scene(scene_path)

func goto_scene(path):
	# This function will usually be called from a signal callback,
	# or some other function in the current scene.
	# Deleting the current scene at this point is
	# a bad idea, because it may still be executing code.
	# This will result in a crash or unexpected behavior.

	# The solution is to defer the load to a later time, when
	# we can be sure that no code from the current scene is running:

	_deferred_goto_scene.call_deferred(path)


func _deferred_goto_scene(path):
	# It is now safe to remove the current scene.
	current_scene.free()

	# Load the new scene.
	var s = ResourceLoader.load(path)

	# Instance the new scene.
	current_scene = s.instantiate()

	# Add it to the active scene, as child of root.
	get_tree().root.add_child(current_scene)

	# Optionally, to make it compatible with the SceneTree.change_scene_to_file() API.
	get_tree().current_scene = current_scene
