class_name PoiData
extends RefCounted

# Colors for each [bracketed] point of interest referenced in narration.
# Chosen to read clearly against the game's dark, warm-amber dusk palette:
# muted and desaturated rather than bright, and distinct from both the
# amber UI accent color and each other.
const POINTS: Dictionary = {
	"copse of trees": {"label": "Copse of Trees", "color": Color(0.48, 0.65, 0.42)},
	"cliff": {"label": "Cliff", "color": Color(0.62, 0.65, 0.68)},
	"marshy-area": {"label": "Marshy Area", "color": Color(0.38, 0.62, 0.58)},
	"stream": {"label": "Stream", "color": Color(0.42, 0.6, 0.75)},
	"flat area of gravel": {"label": "Flat Area of Gravel", "color": Color(0.58, 0.54, 0.46)},
}
