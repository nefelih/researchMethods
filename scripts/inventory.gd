extends Resource
class_name Inventory

#put array of inventory added here
#var memories: Array[MemoryObject] = []
@export var memories: Array[MemoryData] = []

#var possible_items = get_tree().get_nodes_in_group("memory")
func add_memory(memory: MemoryData):
	memories.append(memory)
	print("ALL MEMORIES: ", memories)
	#use memories[i].var method ex: memories[0].id -> parse through to see what data to upload to hud
		
