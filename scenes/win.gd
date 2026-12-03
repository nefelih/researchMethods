extends Node2D

@export var background_music: Resource #change this <
@export var pickup_sfx : Resource

func _ready() -> void:
	GlobalAudioManager.play_track(background_music, 5)

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("pick_up"):
		GlobalAudioManager.play_SFX(pickup_sfx, 2)
		get_tree().change_scene_to_file("res://scenes/start.tscn")
		

	
