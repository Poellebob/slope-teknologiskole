extends Node3D

var first := false
var last := 1
var nextPosition := Vector3(0,0,100)
@export var obstecles : Array[PackedScene]

func _ready() -> void:
	spawnObstecles()

func spawnObstecles():
	while nextPosition.z <= 2000 * last:
		var obstecle = obstecles[randi() % len(obstecles)].instantiate()
		obstecle.position = nextPosition
		add_child(obstecle)
		nextPosition.z += 100
	last += 1

func _on_plane_1_hlav_vejs() -> void:
	if first:
		$Plane2.position += Vector3(0, 0, 4000)
	else:
		first = true
	
	spawnObstecles()


func _on_plane_2_hlav_vejs() -> void:
	$Plane1.position += Vector3(0, 0, 4000)
	
	spawnObstecles()
