extends Sprite2D

var velx
var vely
var grav

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $OnScreen.is_on_screen():
		global_position.x += velx * delta
		global_position.y += vely * delta
		vely += grav.y * delta
		
