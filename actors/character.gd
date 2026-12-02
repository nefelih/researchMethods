
extends CharacterBody3D
class_name Player

signal memory_pickup

@export var inventory: Inventory

@onready var camera = $Camera3D
@onready var can_move: bool = true

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var speed = 1.5
var mouse_sensitivity = 0.002 #look around ?

var walking_sfx = preload("res://assets/audio/walking_sfx.mp3")


func _ready():
	walking_sfx.loop = true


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
		
		if get_real_velocity().length() > 0.01:
			GlobalAudioManager.play_walking(walking_sfx, 5)
		else:
			GlobalAudioManager.stop_walking()
	else:
		GlobalAudioManager.stop_walking()


func _exit_tree():
	GlobalAudioManager.stop_walking()
