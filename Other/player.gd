extends CharacterBody2D


const SPEED = 2.0
const MAX_JUMP_LENGTH = 280.0
const VERT = Vector2(0, -100)

@onready var path = $Path
@export var stamina_bar: TextureProgressBar
@export var points: Label
@onready var sprite = $Sprite2D
@onready var collision = $CollisionShape2D
@onready var ray = $RayCast2D
@onready var particles = $CPUParticles2D

signal dead

var point_num := 0:
	set(value):
		point_num = value
		points.text = str(point_num)

enum State {STATIONARY, CHARGING, JUMPING}
var jump_direction := Vector2.ZERO
var jump_length := 0.0
var jump_increasing := true
var jump_position := Vector2.ZERO
var jump_speed := 10.0
var jump_state = State.STATIONARY
var jump_position_global := Vector2.ZERO
var init_position = Vector2.ZERO
var drain = 0.05
var drain_timer = 2.0
var max_drain_timer = 2.0
var is_dead = false
var dying_anim = 1.0
var moving_platform_direction := Vector2.ZERO
var grounded_areas = []
var is_on_wall := false
var respawn_buffer = 3

var stamina := 100.0:
	set(value):
		stamina = value
		stamina_bar.value = stamina
		if stamina <= 0:
			die()
var ticker = 0.0
	

func _physics_process(delta: float) -> void:
	if not is_dead:
	# Add the gravity.
		if Input.is_action_just_pressed("jump") and jump_state == State.STATIONARY and grounded_areas.size() > 0:
			path.visible = true
			jump_length = 0.0
			jump_state = State.CHARGING
			drain = 0.05
			max_drain_timer = 2.0
			drain_timer = max_drain_timer
			stamina -= 1
			velocity = Vector2.ZERO
		if Input.is_action_pressed("jump") and jump_state == State.CHARGING:
			jump_direction = get_local_mouse_position().normalized()
			if jump_increasing == true:
				jump_length += jump_speed
			else:
				jump_length -= jump_speed
			
			if jump_length > MAX_JUMP_LENGTH:
				jump_increasing = false
			elif jump_length < 0.0:
				jump_increasing = true
			jump_position = jump_direction * jump_length
			# visual updates
			path.destination = jump_position
			stamina -= drain
			drain_timer -= delta
			if drain_timer <= 0:
				max_drain_timer = 0.8*max_drain_timer
				drain_timer = max_drain_timer
				drain += 0.1
			rotate_player()
			global_position += moving_platform_direction
			jump_position_global = global_position
			if grounded_areas.size() == 0 and respawn_buffer <= 0:
				die()
		if (Input.is_action_just_released("jump") or stamina <= 0) and jump_state == State.CHARGING:
			path.visible = false
			jump_state = State.JUMPING
			jump_position_global = global_position + jump_position
			init_position = global_position
			var t = 0
		
		if jump_state == State.JUMPING:
			global_position = _cubic_bezier(init_position, init_position + VERT, jump_position_global + VERT, jump_position_global, ticker)
			ticker += 0.04
			if ticker >= 1.0:
				back_to_idle()
		elif jump_state == State.STATIONARY:
			if grounded_areas.size() > 0:
				moving_platform_direction = grounded_areas[0].direction
			if jump_position_global != global_position:
				jump_position_global = global_position
			if is_on_wall and grounded_areas.size() == 0:
				global_position.y += 10
			elif grounded_areas.size() == 0 and respawn_buffer <= 0:
				die()
			global_position += moving_platform_direction
			rotate_player()
			if respawn_buffer > 0:
				respawn_buffer -= 1
			
	else:
		scale = Vector2(dying_anim, dying_anim)
		dying_anim -= .05
		if dying_anim <= 0:
			dying_anim = 1.0
			scale = Vector2(dying_anim, dying_anim)
			is_dead = false
			dead.emit()
	
func _cubic_bezier(p0: Vector2, p1: Vector2, p2: Vector2, p3: Vector2, t: float):
	var q0 = p0.lerp(p1, t)
	var q1 = p1.lerp(p2, t)
	var q2 = p2.lerp(p3, t)

	var r0 = q0.lerp(q1, t)
	var r1 = q1.lerp(q2, t)

	var s = r0.lerp(r1, t)
	return s

func replenish_stamina(value):
	stamina += value
	if stamina > 100.0:
		stamina = 100

func back_to_idle():
	ticker = 0
	jump_state = State.STATIONARY
	global_position = jump_position_global
	particles.emitting = true
	
func die():
	is_dead = true
	path.visible = false
func rotate_player():
	sprite.look_at(get_global_mouse_position())
	sprite.rotate(PI/2)
func on_moving_platform(direction: Vector2):
	moving_platform_direction = direction
func off_moving_platform():
	moving_platform_direction = Vector2.ZERO
#func _draw() -> void:
	#draw_circle(init_position - position, 3, Color.WHITE)
	#draw_circle(init_position + VERT - position, 3, Color.WHITE)
	#draw_circle(jump_position_global + VERT - position, 3, Color.WHITE)
	#draw_circle(jump_position_global - position, 3, Color.WHITE)

		
