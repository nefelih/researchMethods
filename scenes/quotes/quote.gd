extends Node3D
class_name Quote

@export_multiline var text: String = ""

func _ready() -> void:
	$MeshInstance3D.mesh.set_text(text)
	print("HELLO MESH TEXT", $MeshInstance3D.mesh.text)
