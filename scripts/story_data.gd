class_name StoryData
extends RefCounted

# Each node: text, and a list of choices.
# A choice may include "effects" (resource deltas) and "requires"
# (minimum resource levels needed for the choice to be available).
const NODES: Dictionary = {
	"arrival": {
		"text": "You approach the hilltop with a tired sense of satisfaction. Here in the wilderness, on the edges of civilization, is the perfect place for you to complete your studies without being disturbed. Your thoughts race ahead to the future: A tower. A place you can live and do your work, without prying eyes. A place where you can collect your notes, refine your art, and ponder the secrets of the universe.",
		"choices": [
			{
				"label": "You survey the area",
				"next": "survey_area",
			},
		],
	},
	"survey_area": {
		"text": "In the light of the setting sun, you can see both the area around you, and that some ways off into the distance. The hilltop has on it a dense [copse of trees]. The trees thin out as you get to your current spot, which you've selected as being open, and conducive to building. In your immediate area, there's a [flat area of gravel], which might make a good foundation..., transitioning to an outcropping of stone that forms a small [cliff] on one side. On the other, tall grass springs up and gently descends downward until it reaches a [marshy-area]. The cries of innumerable insects fades beyond into the faint murmer of water from a small [stream].",
		"choices": [],
	},
}
