extends Area2D

@onready var solid_train = $train1
@onready var empty_train = $train2
@onready var coll = $CollisionShape2D
var direction = Vector2(5, 0)
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	global_position.x += 5
	if global_position.x > 2000:
		queue_free()

func set_train(value):
	if value == true:
		solid_train.visible = true
		empty_train.visible = false
		coll.disabled = false
	if value == false:
		solid_train.visible = false
		empty_train.visible = true
		coll.disabled = true

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.grounded_areas.append(self)


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.grounded_areas.erase(self)
