
extends AudioStreamPlayer

#var current_track_name : String = ""
var current_music_track : AudioStream
var walking_player: AudioStreamPlayer


#default value of volume = 1
func play_track(new_stream: AudioStream, volume = 1.0):
	if (stream == new_stream and playing):
		return

	stream = new_stream

	if stream is AudioStreamWAV:
		stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
		stream.loop_begin = 0
		stream.loop_end = int(stream.get_length() * stream.mix_rate)

	volume_db = volume
	play()
	
	
func play_SFX(new_stream: AudioStream, volume = 1.0):
	var sfx_player = AudioStreamPlayer2D.new()
	sfx_player.stream = new_stream
	sfx_player.volume_db = volume
	sfx_player.name = "SFX_Instance"
	add_child(sfx_player)
	sfx_player.play()
	
	await sfx_player.finished
	sfx_player.queue_free()


# Walking SFX
func play_walking(new_stream: AudioStream, volume = -12.0):
	if new_stream == null:
		return
		
	if walking_player == null:
		walking_player = AudioStreamPlayer.new()
		add_child(walking_player)
	
	if not walking_player.playing:
		walking_player.stream = new_stream
		walking_player.volume_db = volume
		walking_player.play()


func stop_walking():
	if walking_player != null:
		walking_player.stop()
