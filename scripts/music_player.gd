extends AudioStreamPlayer

const TRACK := "res://audio/music/wanderlust.mp3"


func _ready() -> void:
	var music: AudioStream = load(TRACK)
	if music is AudioStreamMP3:
		music.loop = true
	stream = music
	volume_db = -10.0
	play()
