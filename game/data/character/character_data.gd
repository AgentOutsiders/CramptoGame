# Resource that holds all the data of one character
# Each character is a .tres file filled in the inspector
extends Resource
class_name CharacterData

# Name and description shown in the character select screen
@export var character_name: String = ""

# Main profile of the character: where they did their school before the university
# 0 = native, 1 = arrived in France before the bac, 2 = arrived after the bac
@export_enum("Natif", "Mobilité pré-bac", "Mobilité post-bac") var mobility: int = 0

# Small picture used in the character select thumbnails
@export var portrait: Texture2D

# Image with all the idle animation frames side by side
@export var idle_sheet: Texture2D
@export_multiline var description: String = ""

@export_group("Stats")

# Stats between 0 and 100
@export var scientific: int = 0
@export var literature: int = 0

# Multipliers between 0.5 and 2
@export_range(0.5, 2.0, 0.02) var methodology: float = 1.0
@export_range(0.5, 2.0, 0.02) var attendance: float = 1.0
@export_range(0.5, 2.0, 0.02) var sleep: float = 1.0

# Stats between 0 and 100
@export var social_life: int = 0
@export var hobby: int = 0

@export_group("Situation")

# Kinds of grant, used by the scholarship field
const SCHOLARSHIP_NONE: int = 0
const SCHOLARSHIP_CROUS: int = 1
const SCHOLARSHIP_MERIT: int = 2

# Students from outside the European Union need a residence permit and can only work a limited number of hours
@export_enum("Française", "Citoyen de l'UE", "Hors UE") var nationality: int = 0
# Who pays the rent: the character, their parents, or nobody because they live with their parents
@export_enum("Lui-même", "Ses parents", "Vit chez ses parents") var rent_payer: int = 0
# The character has a regular job in the evening
@export var has_job: bool = false
# CROUS grant: lost when the character skips too many classes. Merit grant: asks for good grades
@export_enum("Aucune", "Bourse CROUS", "Bourse au mérite") var scholarship: int = 0
@export var is_learning_french: bool = false
@export var is_family_abroad: bool = false
# The character lives far from the university, the trip takes a lot of time
@export var has_long_commute: bool = false
# Week of the first semester where the residence permit expires, 0 when the character does not need one
# Before the end of this week, the player must send the online file, then go to the prefecture
@export var residence_permit_week: int = 0

@export_group("Money")

# Money of the character at the start of the game
@export var starting_money: int = 500
# Paid every 4 weeks: the rent, or what the character gives at home when they live with their parents
# When the parents pay the rent, they also give this amount, so the player does not lose it
@export var rent_amount: int = 0
# Grant received every 4 weeks (see scholarship): 0 without a grant
# TODO à vérifier : en 2025-2026, la bourse CROUS va d'environ 1 450 € à 6 300 € par an selon l'échelon, versée sur 10 mois.
# Les 260 € d'Antoine correspondent à un échelon moyen
@export var scholarship_amount: int = 0
# Money sent by the parents every 4 weeks, on top of the rent they may pay
@export var family_support: int = 0
