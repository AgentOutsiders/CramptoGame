# Situations of the chosen character, used to know which choices are available and which variant is shown
# Most of them come from the character data, some change during the game (like the work hours of the week)
class_name Situation

enum Type {
	NONE,
	# The character needs a residence permit (students from outside the European Union)
	HAS_RESIDENCE_PERMIT,
	# The character is a citizen of another country of the European Union
	IS_EU_CITIZEN,
	# The character is French
	IS_FRENCH,
	PAYS_OWN_RENT,
	RENT_PAID_BY_PARENTS,
	LIVES_WITH_PARENTS,
	HAS_JOB,
	# CROUS grant: the attendance is checked
	HAS_CROUS_SCHOLARSHIP,
	# Grant that asks for good grades
	HAS_MERIT_SCHOLARSHIP,
	IS_LEARNING_FRENCH,
	IS_FAMILY_ABROAD,
	HAS_LONG_COMMUTE,
	# Foreign students from outside the European Union can only work a limited number of hours
	HAS_WORK_LIMIT,
	# The character can still work this week
	CAN_WORK_MORE,
	LIVES_IN_HOST_FAMILY,
	# The parents send the online file of the residence permit for the character
	PERMIT_FILE_BY_PARENTS,
}

# Nationality of a character, the same order as in CharacterData
const NATIONALITY_FRENCH: int = 0
const NATIONALITY_EU: int = 1
const NATIONALITY_OUTSIDE_EU: int = 2

# Who pays the rent, the same order as in CharacterData
const RENT_PAID_BY_SELF: int = 0
const RENT_PAID_BY_PARENTS_VALUE: int = 1
const RENT_LIVES_WITH_PARENTS: int = 2
const RENT_HOST_FAMILY: int = 3


# True when the situation is true for the chosen character right now
static func is_met(type: Type) -> bool:
	var character: CharacterData = GameManager.selected_character
	if character == null:
		return type == Type.NONE
	match type:
		Type.NONE:
			return true
		Type.HAS_RESIDENCE_PERMIT, Type.HAS_WORK_LIMIT:
			return character.get_nationality() == NATIONALITY_OUTSIDE_EU
		Type.IS_EU_CITIZEN:
			return character.get_nationality() == NATIONALITY_EU
		Type.IS_FRENCH:
			return character.get_nationality() == NATIONALITY_FRENCH
		Type.PAYS_OWN_RENT:
			return character.get_rent_payer() == RENT_PAID_BY_SELF
		Type.RENT_PAID_BY_PARENTS:
			return character.get_rent_payer() == RENT_PAID_BY_PARENTS_VALUE
		Type.LIVES_WITH_PARENTS:
			return character.get_rent_payer() == RENT_LIVES_WITH_PARENTS
		Type.LIVES_IN_HOST_FAMILY:
			return character.get_rent_payer() == RENT_HOST_FAMILY
		Type.PERMIT_FILE_BY_PARENTS:
			return character.get_permit_file_by_parents_week() > 0
		Type.HAS_JOB:
			return character.has_job()
		Type.HAS_CROUS_SCHOLARSHIP:
			return character.get_scholarship() == CharacterData.SCHOLARSHIP_CROUS
		Type.HAS_MERIT_SCHOLARSHIP:
			return character.get_scholarship() == CharacterData.SCHOLARSHIP_MERIT
		Type.IS_LEARNING_FRENCH:
			return character.is_learning_french()
		Type.IS_FAMILY_ABROAD:
			return character.is_family_abroad()
		Type.HAS_LONG_COMMUTE:
			return character.has_long_commute()
		Type.CAN_WORK_MORE:
			if character.get_nationality() != NATIONALITY_OUTSIDE_EU:
				return true
			return GameManager.work_slots_this_week < GameManager.MAX_WORK_SLOTS_PER_WEEK
	return false


# Reason written on a grey card when this situation is missing
static func get_missing_reason(type: Type) -> String:
	match type:
		Type.HAS_RESIDENCE_PERMIT:
			# Since the law of 26 November 2003, the citizens of the EU, the EEA and Switzerland do not need
			# a residence permit in France (directive 2004/38/EC, CESEDA articles L.233-1 and next)
			if is_met(Type.IS_EU_CITIZEN):
				return "Les citoyens de l'UE n'ont pas besoin de titre de séjour."
			return "Réservé aux étudiants qui ont un titre de séjour."
		Type.HAS_JOB:
			return "Tu n'as pas de job fixe."
		Type.CAN_WORK_MORE:
			return "Limite d'heures de travail atteinte cette semaine (%d services)." % GameManager.MAX_WORK_SLOTS_PER_WEEK
		Type.LIVES_WITH_PARENTS:
			return "Tu ne vis pas chez tes parents."
		Type.IS_FAMILY_ABROAD:
			return "Ta famille vit en France."
	return "Pas possible dans ta situation."
