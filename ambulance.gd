extends CharacterBody3D


func _process(delta: float) -> void:
	velocity.x = 20
	move_and_slide()
