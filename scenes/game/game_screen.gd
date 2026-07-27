extends Control

const StoryData := preload("res://scripts/story_data.gd")
const PoiData := preload("res://scripts/poi_data.gd")

@onready var narration_text: RichTextLabel = %NarrationText
@onready var choice_list: VBoxContainer = %ChoiceList
@onready var poi_list: VBoxContainer = %PoiList
@onready var debug_slug_label: Label = %DebugSlugLabel

@onready var resource_value_labels: Dictionary = {
	"firewood": %FirewoodValue,
	"food": %FoodValue,
	"health": %HealthValue,
	"fatigue": %FatigueValue,
	"herbs": %HerbsValue,
}

var _poi_font := _make_poi_font()

var _button_style_normal := _make_button_style(Color(0.086, 0.063, 0.047, 0.85), Color(0.32, 0.22, 0.12, 0.9))
var _button_style_hover := _make_button_style(Color(0.13, 0.09, 0.06, 0.92), Color(0.78, 0.47, 0.18, 1.0))
var _button_style_pressed := _make_button_style(Color(0.06, 0.045, 0.03, 0.9), Color(0.5, 0.32, 0.14, 0.9))
var _button_style_disabled := _make_button_style(Color(0.06, 0.055, 0.05, 0.4), Color(0.18, 0.16, 0.14, 0.4))


func _ready() -> void:
	GameState.resource_changed.connect(_on_resource_changed)
	GameState.poi_discovered.connect(_on_poi_discovered)
	_refresh_all_resources()
	_refresh_poi_list()
	_render_node(GameState.current_node_id)


func _refresh_all_resources() -> void:
	for key in resource_value_labels.keys():
		resource_value_labels[key].text = str(GameState.resources.get(key, 0))


func _on_resource_changed(resource_name: String, value: int) -> void:
	if resource_value_labels.has(resource_name):
		resource_value_labels[resource_name].text = str(value)
	_render_node(GameState.current_node_id)


func _render_node(node_id: String) -> void:
	var node: Dictionary = StoryData.NODES.get(node_id, {})
	var raw_text: String = node.get("text", "...")
	_discover_pois_in_text(raw_text)
	narration_text.text = _style_poi_text(raw_text)

	for child in choice_list.get_children():
		child.queue_free()

	for choice in node.get("choices", []):
		choice_list.add_child(_build_choice_button(choice))

	# TODO(temporary debug scaffolding): remove this slug readout before ship.
	debug_slug_label.text = "[debug] node: %s" % node_id


func _discover_pois_in_text(text: String) -> void:
	for key in PoiData.POINTS.keys():
		if text.contains("[%s]" % key):
			GameState.discover_poi(key)


func _style_poi_text(text: String) -> String:
	for key in PoiData.POINTS.keys():
		var color: Color = PoiData.POINTS[key]["color"]
		text = text.replace("[%s]" % key, "[color=#%s]%s[/color]" % [color.to_html(false), key])
	return text


func _on_poi_discovered(_poi_key: String) -> void:
	_refresh_poi_list()


func _refresh_poi_list() -> void:
	for child in poi_list.get_children():
		child.queue_free()

	for key in GameState.discovered_pois:
		var entry: Dictionary = PoiData.POINTS.get(key, {})
		var label := Label.new()
		label.text = entry.get("label", key)

		var settings := LabelSettings.new()
		settings.font = _poi_font
		settings.font_size = 18
		settings.font_color = entry.get("color", Color.WHITE)
		label.label_settings = settings

		poi_list.add_child(label)


func _make_poi_font() -> SystemFont:
	var font := SystemFont.new()
	font.font_names = PackedStringArray(["EB Garamond", "Garamond", "IM Fell English", "Georgia", "Times New Roman", "Serif"])
	return font


func _build_choice_button(choice: Dictionary) -> Button:
	var requires: Dictionary = choice.get("requires", {})
	var meets: bool = GameState.meets_requirements(requires)

	var button := Button.new()
	button.text = choice.get("label", "...") if meets else "%s (needs %s)" % [choice.get("label", "..."), _missing_resources_text(requires)]
	button.disabled = not meets
	button.custom_minimum_size = Vector2(0, 44)
	button.alignment = HORIZONTAL_ALIGNMENT_LEFT

	button.add_theme_stylebox_override("normal", _button_style_normal)
	button.add_theme_stylebox_override("hover", _button_style_hover)
	button.add_theme_stylebox_override("pressed", _button_style_pressed)
	button.add_theme_stylebox_override("focus", _button_style_hover)
	button.add_theme_stylebox_override("disabled", _button_style_disabled)
	button.add_theme_color_override("font_color", Color(0.85, 0.77, 0.62, 1))
	button.add_theme_color_override("font_hover_color", Color(0.95, 0.75, 0.4, 1))
	button.add_theme_color_override("font_pressed_color", Color(0.7, 0.6, 0.45, 1))
	button.add_theme_color_override("font_disabled_color", Color(0.4, 0.36, 0.3, 0.55))
	button.add_theme_font_size_override("font_size", 19)

	if meets:
		button.pressed.connect(_on_choice_pressed.bind(choice))

	return button


func _missing_resources_text(requires: Dictionary) -> String:
	var missing: Array = []
	for key in requires.keys():
		if GameState.resources.get(key, 0) < requires[key]:
			missing.append(key)
	return ", ".join(missing)


func _on_choice_pressed(choice: Dictionary) -> void:
	SfxPlayer.play_page_turn()
	GameState.apply_choice(GameState.current_node_id, choice)
	_render_node(GameState.current_node_id)


func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu/main_menu.tscn")


func _make_button_style(bg: Color, border: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = bg
	style.border_color = border
	style.border_width_left = 2
	style.border_width_top = 2
	style.border_width_right = 2
	style.border_width_bottom = 2
	style.corner_radius_top_left = 2
	style.corner_radius_top_right = 2
	style.corner_radius_bottom_right = 2
	style.corner_radius_bottom_left = 2
	style.content_margin_left = 16.0
	style.content_margin_top = 8.0
	style.content_margin_right = 16.0
	style.content_margin_bottom = 8.0
	return style
