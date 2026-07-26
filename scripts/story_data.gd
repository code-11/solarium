class_name StoryData
extends RefCounted

# Each node: text, and a list of choices.
# A choice may include "effects" (resource deltas) and "requires"
# (minimum resource levels needed for the choice to be available).
const NODES: Dictionary = {
	"start": {
		"text": "The fire has burned low, and dusk settles heavy over the pines. Somewhere beyond the treeline, an owl asks its question twice and gets no answer. You are warm, for now, and that is enough to think by.",
		"choices": [
			{
				"label": "Feed the fire another log",
				"effects": {"firewood": -1, "fatigue": -1},
				"requires": {"firewood": 1},
				"next": "tend_fire",
			},
			{
				"label": "Read your herbs like an augur reads entrails",
				"effects": {"herbs": -1, "health": 1},
				"requires": {"herbs": 1},
				"next": "study_herbs",
			},
			{
				"label": "Just watch the flames",
				"effects": {"fatigue": 1},
				"next": "watch_flames",
			},
		],
	},
	"tend_fire": {
		"text": "The log catches with a small, private sound, like something exhaling. The light climbs the trunks around you and for a moment you can see how far the dark really goes.",
		"choices": [
			{"label": "Settle back in", "next": "start"},
		],
	},
	"study_herbs": {
		"text": "Yarrow, mullein, a curl of dried nightcap root — you turn them over, naming what you know and guessing at what you don't. Understanding, you've found, is mostly just paying attention long enough.",
		"choices": [
			{"label": "Set them aside", "next": "start"},
		],
	},
	"watch_flames": {
		"text": "You let your thoughts go loose and follow the flames instead — up, sideways, gone. It isn't rest, exactly, but it isn't nothing either.",
		"choices": [
			{"label": "Blink and come back", "next": "start"},
		],
	},
}
