extends Node2D

@onready var lava_fall = $Standable/lava_fall

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	lava_fall.position.x += 3
	if lava_fall.position.x > 1600:
		lava_fall.global_position.x = -190
