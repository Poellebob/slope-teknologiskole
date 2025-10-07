extends Node3D

var first := false
@export var values : Array[PackedScene]

func _on_plane_1_hlav_vejs() -> void:
	if first:
		$Plane2.position += Vector3(0, 0, 4000)
	else:
		first = true


func _on_plane_2_hlav_vejs() -> void:
	$Plane1.position += Vector3(0, 0, 4000)
