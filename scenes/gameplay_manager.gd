extends Node3D
class_name GameplayManager

#changing inventory to be in main gameplay scene so character != in control
@export var memory_objects: Array[PackedScene]
@export var inventory: Inventory
#@export var catalog: ItemCatalog
@export var memory: MemoryData

@onready var player: Player = %Character

#inventory script is stored through the player of "picked_up" objects use it to see what is held


func _ready() -> void:
	#if inventory == null:
		#inventory = catalog.fill_catalog()
	pass	
	
func _process(delta: float) -> void:
	#print("PLAYER INVENTORY: ", player.inventory.memories)
	pass

#affecting the HUD
