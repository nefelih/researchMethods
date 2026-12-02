
extends Node3D
class_name MemoryObject

@export var data: MemoryData

@onready var player: Player

var can_interact: bool = false


var pickup_sfx = preload("../../assets/audio/pickup_sfx.mp3")
var exit_sfx = preload("../../assets/audio/exit_sfx.mp3")

#@onready var inventory: Inventory #not super necessary

func _ready() -> void:
	$Sprite3D.visible = false
	$Backdrop.visible = false
	
func _input(event: InputEvent):
	if (Input.is_action_just_pressed("pick_up") and can_interact == true):
		#player.picked_up(self)
		remove_memory($Sprite3D, player)

func _on_player_detector_body_entered(body: Node3D) -> void:
	if body is Player:
		player_entered(body)
		
func player_entered(body: Node3D) -> void:
	print("memory object entered by player")
	can_interact = true
	player = body
	body.can_move = false
	memory_display($Sprite3D, body)
		
	#removes orb/memoryspawner mesh from sight
	#if $MemorySpawner.is_in_group("memory"):
	$MemorySpawner.queue_free()
		
	#emit to the stats manager
	StatsManager.connection()
	print(StatsManager.current_stat)
	
	#figuring out inventory stufff >
	#removes sprite from possible_items array and puts into inventory array
	#if (possible_items):
		#current_item = possible_items.pop_front()
		#inventory.append(current_item)
		#memory_display(current_item)
	

func memory_display(item: Sprite3D, body: Node3D):
	print("camera 2D coords:", player.camera.get_viewport().get_visible_rect().size / 2)
	var cam_2D = player.camera.get_viewport().get_visible_rect().size / 2
	item.global_position = player.camera.project_position(cam_2D, 1.0)
	$Backdrop.global_position = player.camera.project_position(cam_2D, 1.2)

	$Backdrop.visible = true
	item.visible = true
	GlobalAudioManager.play_SFX(pickup_sfx, 2)
	player.picked_up(data)
	#when this is done with final images, all of the items will be the same size, however these objects are different so theyre just getting manually transformed
	
	
func remove_memory(item: Sprite3D, body: Node3D):
	$Backdrop.visible = false
	item.visible = false
	GlobalAudioManager.play_SFX(exit_sfx, 2)
	body.can_move = true
	can_interact = false
