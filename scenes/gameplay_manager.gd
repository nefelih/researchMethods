extends Node3D
class_name GameplayManager

#changing inventory to be in main gameplay scene so character != in control
@export var memory_objects: Array[PackedScene]
@export var inventory: Inventory
@export var memory: MemoryData
@export var hud: HUDManager
@export var memory_object: MemoryObject

#music
@export var background_music: Resource
@export var white_noise: Resource
@export var bulletin_sfx: Resource

@onready var player : Player = %Character
@onready var timer : Timer = $Timer

var motivation = false
var existence = false
var remembrance = false
var should_monitor = true
var start_string : String = "What are you seaching for...?"

#inventory script is stored through the player of "picked_up" objects use it to see what is held

func _ready() -> void:
#	check to make sure it is looping, longer play through
	GlobalAudioManager.play_track(background_music, 0.1)
	GlobalAudioManager.play_SFX(white_noise, 5)
	if player:
		player.memory_pickup.connect(player_updated)
		StatsManager.pickup_complete.connect(pickup_complete)
	
	hud.display_description(start_string)

	
func _process(delta: float) -> void:
	#screen_pos = player.camera.unproject_position(world_pos)
	pass

#affecting the HUD
func player_updated(memory: MemoryData):
	print("signal player pickup emitted : display memory data")
	timer.stop()
	should_monitor = false
	#StatsManager.pickup_complete.emit(true)
	hud.display_description(memory.text)
	hud.display_name(memory.object_name)
	
func pickup_complete(complete: bool):
	print("TIMER HAS RESTARTED")
	if complete:
		start_timer()
		should_monitor = true
		#StatsManager.pickup_complete.emit(false)

	
func start_timer() -> void:
	if motivation == true || existence == true || remembrance == true:
		print("TIMER RERUNNING")
		var rand_time = randi_range(8, 12)
		timer.start(rand_time)
	

func _on_timer_timeout() -> void:
	if should_monitor:
		if motivation == true:
			var size = GlobalVars.motivation_quotes.size()
			var index = randi_range(0, size-1)
			GlobalAudioManager.play_SFX(bulletin_sfx, 2)
			hud.display_description(start_string + "\n" + GlobalVars.motivation_quotes[index])
			#await get_tree().create_timer(5).timeout
			start_timer()
		
		if existence == true:
			var size = GlobalVars.existence_quotes.size()
			var index = randi_range(0, size-1)
			GlobalAudioManager.play_SFX(bulletin_sfx, 2)
			hud.display_description(start_string + "\n" + GlobalVars.existence_quotes[index])
			#await get_tree().create_timer(5).timeout
			start_timer()
			
		if remembrance == true:
			var size = GlobalVars.remembrance_quotes.size()
			var index = randi_range(0, size-1)
			GlobalAudioManager.play_SFX(bulletin_sfx, 2)
			hud.display_description(start_string + "\n" + GlobalVars.remembrance_quotes[index])
			#await get_tree().create_timer(5).timeout
			start_timer()
	
func _on_motivation_body_entered(body: Node3D) -> void:
	if body is Player:
		player = body
		motivation = true
		start_timer()
		

func _on_existence_body_entered(body: Node3D) -> void:
	if body is Player:
		player = body
		existence = true
		start_timer()


func _on_remembrance_body_entered(body: Node3D) -> void:
	if body is Player:
		player = body
		remembrance = true
		start_timer()


func _on_motivation_body_exited(body: Node3D) -> void:
	if body is Player:
		motivation = false
		timer.stop()


func _on_existence_body_exited(body: Node3D) -> void:
	if body is Player:
		existence = false
		timer.stop()


func _on_remembrance_body_exited(body: Node3D) -> void:
	if body is Player:
		remembrance = false
		timer.stop()
