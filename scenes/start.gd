extends Node2D

#Y = E on the keyboard -> will be Y bc it is the "up" button on custom controller, but pick-up ui on keyboard
@export var background_music: Resource #change this <
@export var pickup_sfx : Resource

func _ready() -> void:
	GlobalAudioManager.play_track(background_music, 2)

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("pick_up"):
		GlobalAudioManager.play_SFX(pickup_sfx, 2)
		get_tree().change_scene_to_file("res://scenes/test_scene.tscn")
