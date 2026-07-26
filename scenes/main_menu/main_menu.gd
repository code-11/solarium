extends Control

@onready var title_label: Label = %TitleLabel
@onready var subtitle_label: Label = %SubtitleLabel
@onready var menu_box: VBoxContainer = %MenuBox
@onready var new_game_button: Button = %NewGameButton
@onready var continue_button: Button = %ContinueButton
@onready var settings_button: Button = %SettingsButton
@onready var quit_button: Button = %QuitButton


func _ready() -> void:
	continue_button.disabled = not FileAccess.file_exists(GameState.SAVE_PATH)
	new_game_button.grab_focus()
	_fade_in()


func _fade_in() -> void:
	title_label.modulate.a = 0.0
	subtitle_label.modulate.a = 0.0
	menu_box.modulate.a = 0.0

	var tween := create_tween()
	tween.tween_property(title_label, "modulate:a", 1.0, 1.1).set_trans(Tween.TRANS_SINE)
	tween.parallel().tween_property(subtitle_label, "modulate:a", 1.0, 1.1).set_delay(0.25)
	tween.tween_property(menu_box, "modulate:a", 1.0, 0.9).set_trans(Tween.TRANS_SINE)


func _on_new_game_button_pressed() -> void:
	GameState.reset_state()
	get_tree().change_scene_to_file("res://scenes/game/game_screen.tscn")


func _on_continue_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game/game_screen.tscn")


func _on_settings_button_pressed() -> void:
	# TODO: build and open the settings panel.
	print("Settings pressed — no settings panel yet.")


func _on_quit_button_pressed() -> void:
	get_tree().quit()
