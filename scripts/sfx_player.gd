extends AudioStreamPlayer

const PAGE_TURN_SOUNDS: Array[String] = [
	"res://audio/effects/49053354-page-turn-305789.mp3",
	"res://audio/effects/creatorshome-turn-a-page-336933.mp3",
	"res://audio/effects/freesound_community-book-turn-page-2-92381.mp3",
]


func _ready() -> void:
	volume_db = -4.0


func play_page_turn() -> void:
	var path: String = PAGE_TURN_SOUNDS[randi() % PAGE_TURN_SOUNDS.size()]
	stream = load(path)
	play()
