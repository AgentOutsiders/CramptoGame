extends Resource
class_name StatModifier

@export var _stat_type: StatType.Type
@export var _flat_bonus: int = 0
@export var _multiplier_bonus: float = 0.0


# Creates an effect made in the code (not loaded from a .tres file)
static func create(stat_type: StatType.Type, flat_bonus: int = 0, multiplier_bonus: float = 0.0) -> StatModifier:
	var modifier: StatModifier = StatModifier.new()
	modifier._stat_type = stat_type
	modifier._flat_bonus = flat_bonus
	modifier._multiplier_bonus = multiplier_bonus
	return modifier


func get_stat_type() -> StatType.Type:
	return _stat_type

func get_flat_bonus() -> int:
	return _flat_bonus

func get_multiplier_bonus() -> float:
	return _multiplier_bonus
