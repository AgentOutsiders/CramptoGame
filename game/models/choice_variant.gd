# Other version of a choice for the characters in a given situation
# Example: "Livrer des repas" does not have the same meaning when the parents pay the rent
extends Resource
class_name ChoiceVariant

# The variant is used when this situation is true (see Situation.Type)
@export var _condition: Situation.Type = Situation.Type.NONE
# Empty texts keep the ones of the choice
@export var _name: String = ""
@export var _description: String = ""
@export_multiline var _explanation: String = ""
# true: the money and the stats below replace the ones of the choice
@export var _has_own_effects: bool = false
@export var _money_impact: int = 0
@export var _stats_modifiers: Array[StatModifier] = []


func get_condition() -> Situation.Type:
	return _condition


func get_variant_name() -> String:
	return _name


func get_description() -> String:
	return _description


func get_explanation() -> String:
	return _explanation


func has_own_effects() -> bool:
	return _has_own_effects


func get_money_impact() -> int:
	return _money_impact


func get_stat_modifiers() -> Array[StatModifier]:
	_stats_modifiers.make_read_only()
	return _stats_modifiers
