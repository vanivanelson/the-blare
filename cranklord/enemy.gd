extends Area2D

var base_position : Vector2

var timer_sine_x
@export var sine_x = {
	"amplitude" = 100,
	"interval" = 2,
	"offset" = 0.5
	}
var timer_sine_y
@export var sine_y = {
	"amplitude" = 100,
	"interval" = 2,
	"offset" = 0
	}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	base_position = global_position
	timer_sine_x = sine_x["offset"] * TAU / sine_x["interval"]
	timer_sine_y = sine_y["offset"] * TAU / sine_y["interval"]


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

func _physics_process(delta: float) -> void:
	timer_sine_x += delta * TAU / sine_x["interval"] 
	timer_sine_y += delta * TAU / sine_y["interval"] 
	
	if timer_sine_x > TAU: timer_sine_x = timer_sine_x - TAU
	if timer_sine_y > TAU: timer_sine_y = timer_sine_y - TAU
	
	global_position.x = sin(timer_sine_x) * sine_x["amplitude"] + base_position.x
	global_position.y = sin(timer_sine_y) * sine_y["amplitude"] + base_position.y


func _on_player_shoot() -> void:
	if  overlaps_area(get_node("../Player/Gun")):
		die()
 # Replace with function body.

func die():
	print("ow man that hurt")
	queue_free()

func _on_screen_entered() -> void:
	$AnimatedSprite2D.play()
