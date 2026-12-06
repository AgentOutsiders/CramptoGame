# End screen shown when the run is over: a paper banner with the result and the reason
extends Control

const MAIN_MENU_PATH: String = "res://ui/main/main_menu.tscn"

# Ink colors: red pen for a defeat, green pen for a victory
const DEFEAT_COLOR: Color = Color(0.72, 0.13, 0.13, 1)
const VICTORY_COLOR: Color = Color(0.13, 0.5, 0.22, 1)

@onready var title_label: Label = %TitleLabel
@onready var reason_label: Label = %ReasonLabel
@onready var menu_button: Button = %MenuButton
@onready var advice_panel: PanelContainer = %AdvicePanel
@onready var advice_label: RichTextLabel = %AdviceLabel
@onready var advice_title_label: Label = %AdviceTitleLabel
@onready var background: SeasonBackground = %Background

# Background of the victory, and of each defeat, animated or still
const VICTORY_BACKGROUND: Texture2D = preload("res://assets/background/end/victory.png")
const DEFEAT_BACKGROUNDS: Dictionary = {
	GameManager.DEFEAT_RENT: preload("res://assets/background/end/defeat_rent.png"),
	GameManager.DEFEAT_SCHOOL: preload("res://assets/background/end/defeat_school.png"),
	GameManager.DEFEAT_DEPRESSION: preload("res://assets/background/end/defeat_depression.png"),
}

# Text of the box shown after a victory
const VICTORY_TEXT: String = ("Tu as su garder l'équilibre entre tes études, ton moral et ton budget tout au long de l'année. "
	+ "Bravo pour cette belle gestion de ta vie d'étudiant ! "
	+ "En espérant que ce jeu t'aide à faire les bons choix dans des situations de la vraie vie !")

# Color of the stat names in the advice, the same yellow as the tips of the briefing
const STAT_COLOR: String = "#ffd966"


# Called when the scene is loaded
func _ready() -> void:
	menu_button.pressed.connect(_on_menu_pressed)

	# When the mouse goes on the button, it takes the focus so it gets highlighted
	menu_button.mouse_entered.connect(menu_button.grab_focus)

	if GameManager.has_won:
		title_label.text = "Victoire"
		title_label.add_theme_color_override("font_color", VICTORY_COLOR)
	else:
		title_label.text = "Défaite"
		title_label.add_theme_color_override("font_color", DEFEAT_COLOR)

	reason_label.text = _get_reason_text(GameManager.end_reason)
	reason_label.visible = reason_label.text != ""

	# Without a background of its own, the end screen keeps the background of the season
	var picture: Texture2D = null
	if GameManager.has_won:
		picture = VICTORY_BACKGROUND
	elif DEFEAT_BACKGROUNDS.has(GameManager.end_reason):
		picture = DEFEAT_BACKGROUNDS[GameManager.end_reason]
	if picture != null:
		# A sprite sheet is as wide as 12 frames, any other picture is a still background
		if picture.get_width() == SeasonBackground.FRAME_WIDTH * SeasonBackground.COLUMNS:
			background.use_sheet(picture)
		else:
			background.use_picture(picture)

	# The box under the banner congratulates the player after a victory,
	# and gives an advice after a defeat with a known reason
	var box_text: String
	if GameManager.has_won:
		advice_title_label.text = "Félicitations !"
		box_text = VICTORY_TEXT
	else:
		advice_title_label.text = "Conseil pour la prochaine fois"
		box_text = _get_advice_text(GameManager.end_reason)
	advice_label.text = box_text
	advice_panel.visible = box_text != ""

	# We put the chosen highlighter color on the button
	Highlighter.apply(self)
	menu_button.grab_focus()


# Returns the sentence written under the title for each end reason
func _get_reason_text(reason: String) -> String:
	match reason:
		GameManager.DEFEAT_RENT:
			return "Tu n'as pas pu payer ton loyer"
		GameManager.DEFEAT_DEPRESSION:
			return "Ta santé mentale a lâché"
		GameManager.DEFEAT_SCHOOL:
			return "Tu as raté ton année"
		_:
			return ""


# Returns the advice for the next game, depending on what made the player lose
func _get_advice_text(reason: String) -> String:
	match reason:
		GameManager.DEFEAT_RENT:
			return ("Garde toujours au moins %d € de côté avant le loyer, qui tombe toutes les %d semaines. "
				+ "Attention aux abonnements de la boutique : ils sont prélevés en plus du loyer. "
				+ "Les petits boulots proposés pendant la semaine aident à remplir la caisse.") % [GameManager.RENT_AMOUNT, GameManager.RENT_FREQUENCY_WEEKS]
		GameManager.DEFEAT_DEPRESSION:
			return ("Ton moral dépend de ta %s et de tes %s, multipliés par ton %s. "
				+ "Ne sacrifie pas tes nuits pour réviser et garde du temps pour tes amis et pour souffler. "
				+ "Et dans la vraie vie, si ça ne va pas, parles-en à un proche ou au service de santé de ta fac.") % [
					_stat(StatType.Type.SOCIAL_LIFE), _stat(StatType.Type.LEISURE), _stat(StatType.Type.SLEEP)]
		GameManager.DEFEAT_SCHOOL:
			return ("Ta scolarité dépend de la %s et de la %s, multipliées par ta %s et ton %s. "
				+ "Aller en cours et travailler régulièrement sont les clés pour réussir.") % [
					_stat(StatType.Type.SCIENTIFIC), _stat(StatType.Type.LITERATURE),
					_stat(StatType.Type.METHODOLOGY), _stat(StatType.Type.ATTENDANCE)]
		_:
			return ""


# Returns the name of a stat written in color for the advice text
func _stat(type: StatType.Type) -> String:
	return "[color=%s]%s[/color]" % [STAT_COLOR, StatType.display_name(type)]


# Goes back to the main menu
func _on_menu_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(MAIN_MENU_PATH)
