extends Area2D

#@export var particles : PackedScene

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass




func _on_body_entered(body: Node2D) -> void:
	body.pickup()
	
	#var part_instance = particles.instantiate()
	#part_instance.set_deferred("global_position", global_position)
	#get_tree().root.call_deferred("add_child", part_instance)
	#part_instance.restart()
	
	queue_free()
