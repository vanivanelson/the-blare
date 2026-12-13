extends CharacterBody2D

@onready var anim := $AnimatedSprite2D
@onready var gun := $Gun
@onready var shot_cd := $ShotCD

@export var dead : PackedScene

var SPEED = 400
const JUMP_VELOCITY = -300
var accel = 30
var grounded
const grounded_max = 4
var big_jump
var big_jump_max = 0.25
var jumping = false

var speed_level = 1
var alive = true

signal shoot
signal reset

func _ready() -> void:
	grounded = grounded_max
	big_jump = big_jump_max

func _physics_process(delta: float) -> void:
	if not alive: return
	
	var animate : String
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		grounded -= 1
	else:
		grounded = grounded_max
		big_jump = big_jump_max

	# Handle jump.
	if Input.is_action_just_pressed("jump") and grounded > 0:
		jumping = true
	
	if jumping and Input.is_action_pressed("jump"):
		velocity.y = JUMP_VELOCITY
		big_jump -= delta
	
	if Input.is_action_just_released("jump") or big_jump < 0:
		jumping = false

	# Get the input direction and handle the movement/deceleration.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = move_toward(velocity.x, direction * SPEED, accel)
		animate = "run"
	else:
		velocity.x = move_toward(velocity.x, 0, accel)
		animate = "idle"
	if not is_on_floor():
		animate = "jump"
	
	if direction < 0:
		anim.flip_h = true
		gun.rotation_degrees = 180
	elif direction > 0:
		anim.flip_h = false
		gun.rotation_degrees = 0
	
	if Input.is_action_pressed("move_up"):
		anim.animation = animate + "_" + "up"
		anim.flip_v = false
		gun.rotation_degrees = -90
	elif Input.is_action_pressed("move_down"):
		anim.animation = animate + "_" + "up"
		anim.flip_v = true
		gun.rotation_degrees = 90
	else:
		anim.animation = animate + "_" + "side"
		anim.flip_v = false
		gun.rotation_degrees = int(anim.flip_h) * 180
	if animate == "run": anim.play()
	
	if shot_cd.is_stopped():
		gun.modulate = "ffffffbb"
		if Input.is_action_just_pressed("shoot"):
			shoot.emit()
			shot_cd.start()
			$Gunshot.pitch_scale = randf_range(0.8, 1.2)
			$Gunshot.play()
	else:
		gun.modulate = "ffff0033"
	
	if velocity.y > 2000: die()
	
	move_and_slide()

func _process(delta: float) -> void:
	pass

func pickup():
	SPEED += 50
	speed_level += 1
	big_jump_max += 0.01
	accel += 2

func die():
	print("nooooo")
	
	var dead_instance = dead.instantiate()
	dead_instance.set_deferred("global_position", global_position)
	dead_instance.set_deferred("velx", velocity.x)
	dead_instance.set_deferred("vely", velocity.y)
	dead_instance.set_deferred("grav", get_gravity())
	get_tree().root.call_deferred("add_child", dead_instance)
	
	alive = false
	anim.visible = false
	gun.visible = false
	
	reset.emit()

func _on_hurtbox_area_entered(area: Area2D) -> void:
	die()
