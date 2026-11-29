extends Node
class_name ItemCatalog

@export var memories: Array[Node] = []
#@export var memories: Array[MemoryData] = []


func fill_catalog() -> void:
	memories = get_tree().get_nodes_in_group("memory")
	

func display_memories() -> void:
	print("ALL MEMORIES ARRAY: ", memories)
		

#func get_memory(memory_id: StringName) -> MemoryData:
	#for object in memories:
		#if memory_id == memory_id:
			#print("CURRENT MEMORY SELECTED: ", object)
			#return object
	#return null
		#
#func get_rand_memory() -> MemoryData:
	#if memories.is_empty() != false:
		#return memories.pick_random()	
	#else:
		#return null
