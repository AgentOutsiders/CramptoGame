# An "Imprévu": a problem of daily life, with the choices the player can make to answer it
extends Resource
class_name Event

@export var _title : String
@export var _description : String
@export var _choices : Array[Choice]
# Characters who can get this event, empty for an event that can happen to everyone
@export var _characters : Array[CharacterData]

func get_title() -> String :
	return _title

func get_description() -> String :
	return _description

func get_choices() -> Array[Choice] :
	_choices.make_read_only()
	return _choices

# True when the event can happen to this character
func is_for_character(character : CharacterData) -> bool :
	if _characters.is_empty():
		return true
	if character == null:
		return false
	for event_character : CharacterData in _characters:
		if event_character.resource_path == character.resource_path:
			return true
	return false
