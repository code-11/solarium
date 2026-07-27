extends Node

signal resource_changed(resource_name: String, value: int)
signal node_changed(node_id: String)
signal poi_discovered(poi_key: String)

const SAVE_PATH := "res://savegame.json"
const DEFAULT_NODE_ID := "arrival"

const DEFAULT_RESOURCES: Dictionary = {
	"firewood": 3,
	"food": 3,
	"health": 5,
	"fatigue": 0,
	"herbs": 1,
}

var max_resources: Dictionary = {
	"firewood": 8,
	"food": 8,
	"health": 5,
	"fatigue": 5,
	"herbs": 8,
}

var resources: Dictionary = DEFAULT_RESOURCES.duplicate()
var current_node_id: String = DEFAULT_NODE_ID
var history: Array = []
var discovered_pois: Array = []


func _ready() -> void:
	_load_state()


func meets_requirements(requires: Dictionary) -> bool:
	for key in requires.keys():
		if resources.get(key, 0) < requires[key]:
			return false
	return true


func discover_poi(poi_key: String) -> void:
	if poi_key in discovered_pois:
		return
	discovered_pois.append(poi_key)
	poi_discovered.emit(poi_key)
	_save_state()


# Applies a chosen story option: adjusts resources, moves to the next node,
# records the choice in history, and autosaves — so every click is captured
# for the JSON save file without a separate save step.
func apply_choice(from_node_id: String, choice: Dictionary) -> void:
	var effects: Dictionary = choice.get("effects", {})
	for key in effects.keys():
		if resources.has(key):
			var limit: int = max_resources.get(key, 99)
			resources[key] = clampi(resources[key] + effects[key], 0, limit)
			resource_changed.emit(key, resources[key])

	var next_node_id: String = choice.get("next", from_node_id)
	history.append({
		"from": from_node_id,
		"choice": choice.get("label", ""),
		"to": next_node_id,
		"effects": effects,
	})
	current_node_id = next_node_id
	node_changed.emit(next_node_id)
	_save_state()


func reset_state() -> void:
	resources = DEFAULT_RESOURCES.duplicate()
	current_node_id = DEFAULT_NODE_ID
	history = []
	discovered_pois = []
	_save_state()


func _load_state() -> void:
	if not FileAccess.file_exists(SAVE_PATH):
		return

	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		return
	var data = JSON.parse_string(file.get_as_text())
	file.close()

	if typeof(data) != TYPE_DICTIONARY:
		return

	if data.has("resources") and typeof(data["resources"]) == TYPE_DICTIONARY:
		for key in data["resources"].keys():
			if resources.has(key):
				resources[key] = int(data["resources"][key])
	if data.has("current_node"):
		current_node_id = str(data["current_node"])
	if data.has("history") and typeof(data["history"]) == TYPE_ARRAY:
		history = data["history"]
	if data.has("discovered_pois") and typeof(data["discovered_pois"]) == TYPE_ARRAY:
		discovered_pois = data["discovered_pois"]


func _save_state() -> void:
	var data := {
		"current_node": current_node_id,
		"resources": resources,
		"history": history,
		"discovered_pois": discovered_pois,
	}
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		return
	file.store_string(JSON.stringify(data, "\t"))
	file.close()
