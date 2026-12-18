# A choice the player can make: in the morning, in the evening, or as an answer to an "Imprévu"
# A choice can change with the situation of the character (see ChoiceVariant),
# and it can be unavailable: it is then shown in grey with the reason
extends Resource
class_name Choice

# Bits of _moments: the choice is given in the morning, in the evening, or both
const MOMENT_MORNING: int = 1
const MOMENT_EVENING: int = 2

# Steps of the residence permit renewal, the same order as in _permit_step
const PERMIT_STEP_NONE: int = 0
const PERMIT_STEP_FILE: int = 1
const PERMIT_STEP_APPOINTMENT: int = 2

@export var _name : String
@export var _description : String
@export var _money_impact : int
@export var _required_item : Item
# True when the item is used up by the choice (one copy leaves the inventory), false when the player keeps it
@export var _is_item_used_up : bool = false
@export var _stats_modifiers : Array[StatModifier]
@export var _image : Texture2D

@export_group("Choix du jour")
@export var _category: ChoiceCategory.Type = ChoiceCategory.Type.NONE
# Moments of the day where the choice is given, 0 for the choices of the "Imprévus"
@export_flags("Matin", "Soir") var _moments: int = 0
# Place of the card on the screen, the smallest number comes first
@export var _order: int = 0
# Situations needed to make this choice (values of Situation.Type), all of them must be true
@export var _conditions: Array[int] = []
# Situations that remove the choice from the evening (values of Situation.Type), one of them is enough
@export var _evening_hidden_conditions: Array[int] = []
# Short sentence that explains why the choice has these effects
@export_multiline var _explanation: String = ""
# Other versions of the choice, the first one whose situation is true is used
@export var _variants: Array[ChoiceVariant] = []
# Step of the residence permit renewal done by this choice: the online file, then the appointment at the prefecture
@export_enum("Aucune", "Dossier en ligne", "Rendez-vous en préfecture") var _permit_step: int = PERMIT_STEP_NONE


# Variant used for the chosen character, null when the choice is used as it is
func _get_active_variant() -> ChoiceVariant:
	for variant: ChoiceVariant in _variants:
		if variant != null and Situation.is_met(variant.get_condition()):
			return variant
	return null


func get_choice_name() -> String :
	var variant: ChoiceVariant = _get_active_variant()
	if variant != null and variant.get_variant_name() != "":
		return variant.get_variant_name()
	return _name

func get_description() -> String :
	var variant: ChoiceVariant = _get_active_variant()
	if variant != null and variant.get_description() != "":
		return variant.get_description()
	return _description

func get_explanation() -> String :
	var variant: ChoiceVariant = _get_active_variant()
	if variant != null and variant.get_explanation() != "":
		return variant.get_explanation()
	return _explanation

func get_money_impact() -> int :
	var variant: ChoiceVariant = _get_active_variant()
	if variant != null and variant.has_own_effects():
		return variant.get_money_impact()
	return _money_impact

func get_required_item() -> Item :
	return _required_item

func is_item_used_up() -> bool :
	return _is_item_used_up

func get_stat_modifiers() -> Array[StatModifier] :
	var variant: ChoiceVariant = _get_active_variant()
	if variant != null and variant.has_own_effects():
		return variant.get_stat_modifiers()
	_stats_modifiers.make_read_only()
	return _stats_modifiers

func get_image() -> Texture2D :
	return _image

func get_category() -> ChoiceCategory.Type :
	return _category

func get_order() -> int :
	return _order

func get_permit_step() -> int :
	return _permit_step


# True when the choice is given at this moment of the day
func is_for_slot(slot: GameManager.DaySlot) -> bool:
	var moment_bit: int = MOMENT_MORNING if slot == GameManager.DaySlot.MORNING else MOMENT_EVENING
	if _moments & moment_bit == 0:
		return false
	if slot == GameManager.DaySlot.EVENING:
		for condition: int in _evening_hidden_conditions:
			if Situation.is_met(condition as Situation.Type):
				return false
	return true


# Reason why the player cannot make this choice, empty when the choice is available
func get_locked_reason() -> String:
	for condition: int in _conditions:
		if not Situation.is_met(condition as Situation.Type):
			return Situation.get_missing_reason(condition as Situation.Type)
	if _permit_step != PERMIT_STEP_NONE:
		var permit_reason: String = GameManager.get_permit_locked_reason(_permit_step)
		if permit_reason != "":
			return permit_reason
	if _required_item != null and int(GameManager.inventory.get(_required_item, 0)) <= 0:
		return "Il te faut : " + _required_item.get_item_name() + " (boutique)."
	var price: int = -get_money_impact()
	if price > 0 and GameManager.money < price:
		return "Pas assez d'argent : il te faut %d €." % price
	return ""


func is_available() -> bool:
	return get_locked_reason() == ""
