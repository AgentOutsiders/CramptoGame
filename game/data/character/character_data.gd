# Resource that holds all the data of one character
# Each character is a .tres file filled in the inspector
extends Resource
class_name CharacterData

# Name and description shown in the character select screen
@export var _character_name: String = ""

# Main profile of the character: where they did their school before the university
# 0 = native, 1 = arrived in France before the bac, 2 = arrived after the bac
@export_enum("Natif", "Mobilité pré-bac", "Mobilité post-bac") var _mobility: int = 0

# Small picture used in the character select thumbnails
@export var _portrait: Texture2D

# Image with all the idle animation frames side by side
@export var _idle_sheet: Texture2D
@export_multiline var _description: String = ""

@export_group("Stats")

# Stats between 0 and 100
@export var _knowledge: int = 0

# Multipliers between 0.5 and 2
@export_range(0.5, 2.0, 0.02) var _methodology: float = 1.0
@export_range(0.5, 2.0, 0.02) var _attendance: float = 1.0
@export_range(0.5, 2.0, 0.02) var _sleep: float = 1.0

# Stats between 0 and 100
@export var _social_life: int = 0
@export var _hobby: int = 0

@export_group("Situation")

# Values of the _scholarship field, 0 is no grant
const SCHOLARSHIP_CROUS: int = 1
const SCHOLARSHIP_MERIT: int = 2
const SCHOLARSHIP_HOUSING: int = 3

# Students from outside the European Union need a residence permit and can only work a limited number of hours
@export_enum("Française", "Citoyen de l'UE", "Hors UE") var _nationality: int = 0
# Who pays the rent: the character, their parents, nobody because they live with their parents,
# or the character with the help of their parents because they live in a host family
@export_enum("Lui-même", "Ses parents", "Vit chez ses parents", "Famille d'accueil") var _rent_payer: int = 0
# The character has a regular job in the evening
@export var _has_job: bool = false
# CROUS grant: suspended until the end of the semester when the character skips too many classes. Merit grant: asks for good grades
# Housing help: public help for the rent of a student flat, without any condition
@export_enum("Aucune", "Bourse CROUS", "Bourse au mérite", "Aide au logement") var _scholarship: int = 0
@export var _is_learning_french: bool = false
@export var _is_family_abroad: bool = false
# The character lives far from the university, the trip takes a lot of time
@export var _has_long_commute: bool = false
# Week of the first semester where the residence permit expires, 0 when the character does not need one
# Before the end of this week, the player must send the online file, then go to the prefecture
@export var _residence_permit_week: int = 0
# Week of the first semester where the parents send the online file of the residence permit for the character
# 0 when the character must do it alone. Once it is sent, only the prefecture is left
@export var _permit_file_by_parents_week: int = 0

@export_group("Money")

# Money of the character at the start of the game
@export var _starting_money: int = 500
# Paid every 4 weeks: the rent, or what the character gives at home when they live with their parents
# When the parents pay the rent, they also give this amount, so the player does not lose it
@export var _rent_amount: int = 0
# Grant received every 4 weeks (see scholarship): 0 without a grant
# In 2025-2026, the CROUS grant goes from about 1 450 € to 6 300 € a year depending on its level, paid over 10 months
# The housing help of the CAF (APL) for a student in a shared flat is often 100 to 200 € a month:
# the 200 € of Diego and Linh are at the top of this range
@export var _scholarship_amount: int = 0
# Money sent by the parents every 4 weeks, on top of the rent they may pay
# In a host family, it is the part of the host family that the parents pay
@export var _family_support: int = 0


func get_character_name() -> String:
	return _character_name


func get_mobility() -> int:
	return _mobility


func get_portrait() -> Texture2D:
	return _portrait


func get_idle_sheet() -> Texture2D:
	return _idle_sheet


func get_description() -> String:
	return _description


func get_knowledge() -> int:
	return _knowledge


func get_methodology() -> float:
	return _methodology


func get_attendance() -> float:
	return _attendance


func get_sleep() -> float:
	return _sleep


func get_social_life() -> int:
	return _social_life


func get_hobby() -> int:
	return _hobby


func get_nationality() -> int:
	return _nationality


func get_rent_payer() -> int:
	return _rent_payer


func has_job() -> bool:
	return _has_job


func get_scholarship() -> int:
	return _scholarship


func is_learning_french() -> bool:
	return _is_learning_french


func is_family_abroad() -> bool:
	return _is_family_abroad


func has_long_commute() -> bool:
	return _has_long_commute


func get_residence_permit_week() -> int:
	return _residence_permit_week


func get_permit_file_by_parents_week() -> int:
	return _permit_file_by_parents_week


func get_starting_money() -> int:
	return _starting_money


func get_rent_amount() -> int:
	return _rent_amount


func get_scholarship_amount() -> int:
	return _scholarship_amount


func get_family_support() -> int:
	return _family_support
