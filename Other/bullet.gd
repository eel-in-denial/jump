extends CollisionShape2D

var direction = Vector2.ZERO
var speed = 4
var destination = Vector2.ZERO
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _physics_process(delta: float) -> void:
	global_position += direction * speed
	if global_position.distance_to(destination) < 10:
		queue_free()
