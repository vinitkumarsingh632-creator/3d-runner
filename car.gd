extends CharacterBody3D

var acc = 60
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(not is_on_floor()):
		velocity += get_gravity()
	if(Input.is_action_pressed("ui_accept")):
		velocity.x = move_toward(velocity.x,acc,0.5)
	else:
		velocity.x = move_toward(velocity.x, 0, 0.5)
	$"../speed".text = "Speed :" +" "+ str(velocity.x)
	move_and_slide()
