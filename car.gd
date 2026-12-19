extends CharacterBody3D
var friction = 0.07
var acc = 1
var turning_speed  = 2.5
var side_speed: float = 10.0
var engineSpeed = 1.0
var status = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if(not is_on_floor()):
		velocity += get_gravity()
	if(Input.is_action_pressed("ui_up") and status):
		$"../engine".pitch_scale = clampf(velocity.x/25,1.0,2.5)
		velocity.x = move_toward(velocity.x,60,acc)
	elif(Input.is_action_pressed("ui_down") and status):
		velocity.x = move_toward(velocity.x,0,acc *2)
		$"../engine".pitch_scale = clampf(velocity.x/25,1.0,2.5)
	else:
		velocity.x = move_toward(velocity.x, 0, 0.5)
		$"../engine".pitch_scale = clampf(velocity.x/25,1.0,2.5)
	
		
	if(status):
		var steer: float = Input.get_axis("ui_left", "ui_right")
		velocity.z = move_toward(velocity.z, steer * side_speed, 25.0 * delta)

	$"../speed".text = "Speed : " + str(snapped(velocity.x, 0.1))
	
	move_and_slide()


func _on_area_3d_area_entered(area: Area3D) -> void:
	$"../broken".visible = true
	status = false
	$accident.play()
	$siren.play()
	$"../engine".stop()
	$light.light_color =Color.RED
	$Timer.start()
	$"../retry".visible = true





func _on_timer_timeout() -> void:
	if($light.light_color == Color.RED):
		$light.light_color = Color.BLUE
	elif($light.light_color == Color.BLUE):
		$light.light_color = Color.RED


func _on_engine_finished() -> void:
	if(status):
		$"../engine".play()


func _on_siren_finished() -> void:
	$siren.play()
