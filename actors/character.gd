extends CharacterBody3D
class_name Player

@export var inventory: Inventory

signal memory_pickup

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var speed = 1.5
var mouse_sensitivity = 0.002 #look around ?

var can_move: bool = true

func picked_up(memory: MemoryData):
	inventory.add_memory(memory)
	memory_pickup.emit(memory)
	print("CHARACTER INVENTORY: ", inventory.memories)

func get_input():
	var input = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction = transform.basis * Vector3(input.x, 0, input.y)
	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	
	
func _input(event):
	pass
		
	
func _physics_process(delta: float) -> void:
	if (can_move):
		get_input()
		move_and_slide()
