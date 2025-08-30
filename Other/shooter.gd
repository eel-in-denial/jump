extends CollisionShape2D

@onready var marker = $Marker2D
@onready var timer = $Timer
var direction: Vector2
@export var bullet = preload("res://Other/bullet.tscn")
@export var time = 2.0
@export var init_time = 2.0
@export var random = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	direction = global_position.direction_to(marker.global_position).normalized()
	timer.start(init_time)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	var instance = bullet.instantiate()
	instance.direction = direction
	instance.destination = marker.global_position
	instance.global_position = global_position
	get_parent().add_child(instance)
	if random == true:
		time = randf_range(1.0, 3.0)
	timer.start(time)
