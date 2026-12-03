extends Node2D

@export var background_music: Resource #change this <
@export var pickup_sfx : Resource

func _ready() -> void:
	GlobalAudioManager.play_track(background_music, 2)
	choose_quote()

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("pick_up"):
		GlobalAudioManager.play_SFX(pickup_sfx, 5)
		$Quote.clear()
		StatsManager.lose = false
		StatsManager.current_stat = StatsManager.live_time
		StatsManager.restart_timer()
		get_tree().change_scene_to_file("res://scenes/test_scene.tscn")
		
func choose_quote():
	var max = GlobalVars.home_quotes.size() - 1
	var rand_index = randi_range(0, max)
	$Quote.append_text(GlobalVars.home_quotes[rand_index])
	
