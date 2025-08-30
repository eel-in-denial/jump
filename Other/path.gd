extends Node2D

const VERT = Vector2(0, -100)
var destination = Vector2.ZERO

func _process(delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	draw_circle(destination, 5, Color.RED)
	
	draw_circle(_cubic_bezier(Vector2.ZERO, VERT, destination + VERT, destination, 0.16), 3, Color.WHITE)
	draw_circle(_cubic_bezier(Vector2.ZERO, VERT, destination + VERT, destination, 0.33), 3, Color.WHITE)
	draw_circle(_cubic_bezier(Vector2.ZERO, VERT, destination + VERT, destination, 0.5), 3, Color.WHITE)
	draw_circle(_cubic_bezier(Vector2.ZERO, VERT, destination + VERT, destination, 0.66), 3, Color.WHITE)
	draw_circle(_cubic_bezier(Vector2.ZERO, VERT, destination + VERT, destination, 0.83), 3, Color.WHITE)
func _cubic_bezier(p0: Vector2, p1: Vector2, p2: Vector2, p3: Vector2, t: float):
	var q0 = p0.lerp(p1, t)
	var q1 = p1.lerp(p2, t)
	var q2 = p2.lerp(p3, t)

	var r0 = q0.lerp(q1, t)
	var r1 = q1.lerp(q2, t)

	var s = r0.lerp(r1, t)
	return s
