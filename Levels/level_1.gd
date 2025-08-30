extends Node2D

var train = preload("res://Other/train.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var instance = train.instantiate()
	instance.global_position = Vector2(-640, -180)
	add_child(instance)
	var rand = randf_range(0, 1)
	if rand > 0.3:
		instance.set_train(true)
	else:
		instance.set_train(false)
	
