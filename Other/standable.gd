extends Area2D

var direction = Vector2(0, 0)
var points = preload("res://Levels/points.tscn")
# Called when the node enters the scene tree for the first time.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	print ("hghg")
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.grounded_areas.append(self)
		body.on_moving_platform(Vector2.ZERO)


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		body.grounded_areas.erase(self)
