extends Node3D
@onready var road = preload("res://road.tscn")
@onready var previousRoad = $"road1"
@onready var newRoad = $"road2"
@onready var army = preload("res://army.tscn")
@onready var ambulance = preload("res://ambulance.tscn")
var obstacles = []
var status = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if($car.position.x - previousRoad.position.x > 500):
		status = true
		previousRoad.queue_free()
		var memRoad = road.instantiate();
		memRoad.position.x = newRoad.position.x + 420
		print(memRoad.position.x)
		add_child(memRoad)
		previousRoad = newRoad
		newRoad = memRoad
	if(obstacles.size() == 0):
		var newObstacles = [army,ambulance].pick_random()
		var instantaniatedScene = newObstacles.instantiate()
		instantaniatedScene.position.z = [-2,2,0].pick_random()
		instantaniatedScene.position.x = $car.position.x + 50
		add_child(instantaniatedScene)
		obstacles.append(instantaniatedScene)
		print(instantaniatedScene.position.x)
	#elif(obstacles.size() != 0):
		#var newObstacles = [army,ambulance].pick_random()
		#var instatiateScene = newObstacles.instantiate()
		#instatiateScene.position.x = [50,70,80,100].pick_random() + obstacles[obstacles.size() - 1].position.x
		#instatiateScene.position.z = [-2,2,0].pick_random()
		#add_child(instatiateScene)
		#obstacles.append(instatiateScene)
