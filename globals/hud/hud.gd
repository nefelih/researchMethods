extends CanvasLayer
class_name HUDManager

@export var inventory: Inventory
@export var gameplay_manager: GameplayManager

var text_display = false
var name_array: Array[String] = []
var monitor: bool = false

func _ready() -> void:
	StatsManager.stats_updated.connect(update_stats)
	StatsManager.pickup_complete.connect(should_monitor)
	$Stats.value = 100.0
	$Stats2.value = 100.0
	$Stats3.value = 100.0

	#print($Stats.value)
	#connect to stats manager, each stat has a base level, based on keywords from interviews affect each stat differently <- later scope things
	#for now, all stats move the same and the reset exists for all of them
	

func _input(event: InputEvent) -> void:
	#remove this if you want the text to continually display until updated
	#if time, create a system to put random quotes from interviews to help
	if (Input.is_action_just_pressed("pick_up") and text_display == true):
		#win condition
		if StatsManager.win == true:
			win_condition()
			StatsManager.win = false #only run once
		else:
			$Description.clear()
			text_display = false
			$Description.append_text("What are you searching for...?")
			
			
func should_monitor(stat_signal: bool) -> void:
	monitor = stat_signal
	
				
func update_stats(new_stats : int) -> void:
	$Stats.value = new_stats
	$Stats2.value = new_stats
	$Stats3.value = new_stats
	#print("stats value: ", $Stats.value)
	#does not return anything, update all texture progress bars to be max stats when memory object is collected

func display_description(description: String):
	text_display = true
	$Description.clear()
	$Description.append_text(description)

func display_name(memory_name: String):
	name_array.append(memory_name)
	$Items.clear()
	print("NAME ARRAY: ", name_array)
	for item in name_array:
		print(item)
		$Items.append_text(item)
		$Items.newline()
	#print(name)
	
func win_condition():
	print("WIN CONDITION")
	$Description.clear()
	$Description.append_text("You have found all memories...")
	$Timer.start()
	
func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/win.tscn")
	
func lose_condition():
	print("LOSE CONDITION")
	StatsManager.lose = false #only run once
	get_tree().change_scene_to_file("res://scenes/lose.tscn")
	

func _process(delta: float) -> void:
	#lose condition
	if StatsManager.lose == true:
		print("STATS MANAGER.LOST == TRUE > CONDITION: ", StatsManager.lose)
		lose_condition()
		print("STATS MANAGER CONDITION: ", StatsManager.lose)
