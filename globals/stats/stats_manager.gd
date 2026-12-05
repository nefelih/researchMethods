extends Node

signal stats_updated
signal pickup_complete(complete: bool)

@onready var objects = get_tree().get_nodes_in_group("memory")
@onready var pickup_sfx = preload("../../assets/audio/pickup_sfx.mp3")

var current_stat : int = 100
var max_stats : int = 100
var collection_count : int = 0
var win : bool = false
var lose: bool = false

var time_passed : int = Time.get_ticks_msec()
var current_time : int = Time.get_ticks_msec()
var timer : Timer
var live_time = 100.0

func _ready() -> void:
	pickup_complete.emit(false)
	timer = Timer.new()
	timer.wait_time = live_time
	timer.one_shot = true
	timer.timeout.connect(_on_timer_timeout)
	add_child(timer)
	timer.start()
	
func _physics_process(delta: float) -> void:
	if not timer.is_stopped():
		current_stat = timer.time_left
		stats_updated.emit(current_stat)
		
	if (current_stat < 0):
		lose = true
		
	#print("CURRENT_STAT: ", current_stat)
	#print("TIMER TIMER LEFT: ", timer.time_left)
		
func _on_timer_timeout() -> void:
	current_stat = -1
	print("RAN OUT OF TIME")
	
#func pickup_completed():
	##e has been pressed post running into an object
	#pickup_complete.emit()
	
	
func connection():
	var total_objects = objects.size()
	collection_count += 1
#	win condition
	#print("TOTAL OBJECTS: ", total_objects)
	#print("OBJECTS ARRAY: ", objects)
	print(collection_count)
	if (collection_count == total_objects):
		win = true
		#GlobalAudioManager.play_SFX(pickup_sfx, 2)
		#get_tree().change_scene_to_file("res://scenes/win.tscn")

	current_time = time_passed
	timer.start() #reset timer
	current_stat = max_stats
	stats_updated.emit(current_stat)
	#reset shader, or see how to make it not horrible lol
	
func disconnection():
#	create a time that has to do with the time out and then decreases stats, and have that affect the progress bar
#may have to adjust shader code for "destabilization"
	#use time function to make this continually decrease current_stat to < 0 unless connection is called
	pass
	
func restart_timer():
	print("TIMER RESTARTING")
	timer.start(live_time)
