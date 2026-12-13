extends Node2D

@onready var player = get_node("../Player")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label.text = "hello"


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if player.speed_level < 11: $Label.text = "Speed: " + str(player.speed_level)
	else: $Label.text = "Speed: 11. You win yay!!"
