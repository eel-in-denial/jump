extends CollisionShape2D
@onready var pointA = global_position
@onready var pointB = $Marker2D.global_position
@export var speed = 5

var moving_to_a = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	if moving_to_a:
		global_position = global_position.move_toward(pointA, speed)
		if global_position.distance_to(pointA) < 10:
			moving_to_a = false
	else:
		global_position = global_position.move_toward(pointB, speed)
		if global_position.distance_to(pointB) < 10:
			moving_to_a = true
