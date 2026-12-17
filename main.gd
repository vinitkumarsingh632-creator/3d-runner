extends Node3D
@onready var road = preload("res://road.tscn")
@onready var previousRoad = $"road1"
@onready var newRoad = $"road2"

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
