extends Node2D

@onready var level_box = $Level
@onready var player = $Player
@onready var camera = $Camera2D
const max_level = 1
var levels = [preload("res://Levels/level_1.tscn"), preload("res://Levels/level_2.tscn")]
var curr_lvl = 0
var current_level: Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	current_level = levels[curr_lvl].instantiate()
	level_box.add_child(current_level)
	place_player()
	Global.next_level.connect(next_level)
	player.dead.connect(respawn)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if camera.global_position.y != player.jump_position_global.y - 200 and player.jump_position_global.y - 200 < 500:
		camera.global_position.y = move_toward(camera.global_position.y, player.jump_position_global.y - 200, 10)

func place_player():
	player.jump_position_global = current_level.get_node("PlayerSpawn").global_position
	player.back_to_idle()
	camera.global_position.y = player.global_position.y
	
func next_level():
	curr_lvl += 1
	player.stamina = 100
	if curr_lvl <= max_level:
		current_level = levels[curr_lvl].instantiate()
		level_box.get_child(0).queue_free()
		level_box.add_child(current_level)
		place_player()
	else:
		get_tree().change_scene_to_file("res://Levels/ui.tscn")
		

func respawn():
	place_player()
	player.respawn_buffer = 3
	player.stamina = 100.0


func _on_exit_pressed() -> void:
	get_tree().quit()
