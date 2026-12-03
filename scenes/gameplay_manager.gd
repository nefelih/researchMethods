extends Node3D
class_name GameplayManager

#changing inventory to be in main gameplay scene so character != in control
@export var memory_objects: Array[PackedScene]
@export var inventory: Inventory
@export var memory: MemoryData
@export var hud: HUDManager

#music
@export var background_music: Resource
@export var white_noise: Resource

@onready var player: Player = %Character

#inventory script is stored through the player of "picked_up" objects use it to see what is held

func _ready() -> void:
#	check to make sure it is looping, longer play through
	GlobalAudioManager.play_track(background_music, 0.1)
	GlobalAudioManager.play_SFX(white_noise, 5)
	if player:
		player.memory_pickup.connect(player_updated)
		
	
func _process(delta: float) -> void:
	#print("PLAYER INVENTORY: ", player.inventory.memories)
	pass

#affecting the HUD
func player_updated(memory: MemoryData):
	print("signal player pickup emitted : display memory data")
	hud.display_description(memory.text)
	hud.display_name(memory.object_name)
	
