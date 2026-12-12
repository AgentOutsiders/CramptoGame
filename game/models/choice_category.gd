# Category of a choice: the player always knows if a choice is about classes, work, rest...
# Each category has a name, a color and an icon shown on the cards
class_name ChoiceCategory

# NONE is for the choices of the "Imprévus" that have no category yet
enum Type {
	NONE,
	COURS,
	REVISIONS,
	TRAVAIL,
	ADMINISTRATIF,
	LOISIRS,
	REPOS,
	FAMILLE,
}

# Folder of the icons, they are simple placeholders until the real pictures are drawn
const ICON_FOLDER: String = "res://assets/ui/placeholder/"


# Name of the category as shown to the player
static func display_name(type: Type) -> String:
	match type:
		Type.COURS:
			return "Cours"
		Type.REVISIONS:
			return "Révisions"
		Type.TRAVAIL:
			return "Travail"
		Type.ADMINISTRATIF:
			return "Administratif"
		Type.LOISIRS:
			return "Loisirs"
		Type.REPOS:
			return "Repos"
		Type.FAMILLE:
			return "Famille"
	return ""


# Ink color of the category, dark enough to be read on the paper of the cards
static func get_color(type: Type) -> Color:
	match type:
		Type.COURS:
			return Color(0.18, 0.33, 0.7)
		Type.REVISIONS:
			return Color(0.45, 0.28, 0.65)
		Type.TRAVAIL:
			return Color(0.75, 0.42, 0.08)
		Type.ADMINISTRATIF:
			return Color(0.33, 0.38, 0.45)
		Type.LOISIRS:
			return Color(0.2, 0.55, 0.28)
		Type.REPOS:
			return Color(0.12, 0.5, 0.55)
		Type.FAMILLE:
			return Color(0.7, 0.28, 0.45)
	return Color(0.11, 0.14, 0.3)


# Icon of the category, for example category_cours_placeholder.png
static func get_icon(type: Type) -> Texture2D:
	if type == Type.NONE:
		return null
	var key: String = Type.keys()[type].to_lower()
	var path: String = ICON_FOLDER + "category_" + key + "_placeholder.png"
	if not ResourceLoader.exists(path):
		return null
	return load(path)
