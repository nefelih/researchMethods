extends Node

signal stats_updated

@onready var objects = get_tree().get_nodes_in_group("memory")
@onready var pickup_sfx = preload("../../assets/audio/pickup_sfx.mp3")

var current_stat : int = 50
var max_stats : int = 100
var time_passed : int = Time.get_ticks_msec()
var current_time : int = Time.get_ticks_msec()
var collection_count : int = 0

func connection():
	var total_objects = objects.size()
	collection_count += 1
#	win condition
	#print("TOTAL OBJECTS: ", total_objects)
	#print("OBJECTS ARRAY: ", objects)
	print(collection_count)
	if (collection_count == total_objects):
		print("YOU HAVE WON, nav to end")
		GlobalAudioManager.play_SFX(pickup_sfx, 2)
		get_tree().change_scene_to_file("res://scenes/win.tscn")


	current_time = time_passed
	current_stat = max_stats
	stats_updated.emit(current_stat)
	#reset shader, or see how to make it not horrible lol
		
	if (current_stat < 0):
		print("GAME OVER, complete disconnection")
#		transition to end of game scene with some text on black screen
		#create some sort of black out thing/renav to beginning, or depending on interviews add in a quote
	
func disconnection():
#	create a time that has to do with the time out and then decreases stats, and have that affect the progress bar
#may have to adjust shader code for "destabilization"
	#use time function to make this continually decrease current_stat to < 0 unless connection is called
	pass
