extends CharacterBody3D
var friction = 0.07
var acc = 1
var turning_speed  = 2.5
var side_speed: float = 10.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if(not is_on_floor()):
		velocity += get_gravity()
	if(Input.is_action_pressed("ui_up")):
		velocity.x = move_toward(velocity.x,60,acc)
	elif(Input.is_action_pressed("ui_down")):
		velocity.x = move_toward(velocity.x,0,acc *2)
	else:
		velocity.x = move_toward(velocity.x, 0, 0.5)
	
		
	var steer: float = Input.get_axis("ui_left", "ui_right")
	velocity.z = move_toward(velocity.z, steer * side_speed, 25.0 * delta)

	$"../speed".text = "Speed : " + str(snapped(velocity.x, 0.1))
	move_and_slide()
