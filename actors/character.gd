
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
var turn_sfx = preload("res://assets/audio/pickup_sfx.mp3")

var current_rotation: int = 0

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
	if Input.is_action_just_pressed("turn_left"):
		GlobalAudioManager.play_SFX(turn_sfx, 2)
		rotate_y(deg_to_rad(90.0))
		current_rotation = rotation_degrees.y
	
	if Input.is_action_just_pressed("turn_right"):
		GlobalAudioManager.play_SFX(turn_sfx, 2)
		rotate_y(deg_to_rad(-90.0))
		current_rotation = rotation_degrees.y
			
	
func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("look_back"):
		var back_rotation = current_rotation - 180.0
		rotation_degrees.y = back_rotation
	if Input.is_action_just_released("look_back"):
		rotation_degrees.y = current_rotation
	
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
