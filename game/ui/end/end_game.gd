# End screen shown when the run is over: a paper banner with the result and the reason
extends Control

const MAIN_MENU_PATH: String = "res://ui/main/main_menu.tscn"

# Ink colors: red pen for a defeat, green pen for a victory
const DEFEAT_COLOR: Color = Color(0.72, 0.13, 0.13, 1)
const VICTORY_COLOR: Color = Color(0.13, 0.5, 0.22, 1)

@onready var _title_label: Label = %TitleLabel
@onready var _reason_label: Label = %ReasonLabel
@onready var _menu_button: Button = %MenuButton
@onready var _advice_panel: PanelContainer = %AdvicePanel
@onready var _advice_label: RichTextLabel = %AdviceLabel
@onready var _advice_title_label: Label = %AdviceTitleLabel
@onready var _background: SeasonBackground = %Background

# Background of the victory, and of each defeat, animated or still
const VICTORY_BACKGROUND: Texture2D = preload("res://assets/background/end/victory.png")
const DEFEAT_BACKGROUNDS: Dictionary = {
	GameManager.DEFEAT_RENT: preload("res://assets/background/end/defeat_rent.png"),
	GameManager.DEFEAT_SCHOOL: preload("res://assets/background/end/defeat_school.png"),
	GameManager.DEFEAT_DEPRESSION: preload("res://assets/background/end/defeat_depression.png"),
	GameManager.DEFEAT_OQTF: preload("res://assets/background/end/defeat_oqtf.png"),
}

# Text of the box shown after a victory, %s is "du semestre" or "de l'année"
const VICTORY_TEXT: String = ("Tu as su garder l'équilibre entre tes études, ton moral et ton budget tout au long %s. "
	+ "Bravo pour cette belle gestion de ta vie d'étudiant ! "
	+ "En espérant que ce jeu t'aide à faire les bons choix dans des situations de la vraie vie !")

# Color of the stat names in the advice, the same yellow as the tips of the briefing
const STAT_COLOR: String = "#ffd966"


# Called when the scene is loaded
func _ready() -> void:
	_menu_button.pressed.connect(_on_menu_pressed)

	# When the mouse goes on the button, it takes the focus so it gets highlighted
	_menu_button.mouse_entered.connect(_menu_button.grab_focus)

	if GameManager.has_won:
		_title_label.text = "Victoire"
		_title_label.add_theme_color_override("font_color", VICTORY_COLOR)
		_reason_label.text = _get_victory_text()
	else:
		_title_label.text = "Défaite"
		_title_label.add_theme_color_override("font_color", DEFEAT_COLOR)
		_reason_label.text = _get_reason_text(GameManager.end_reason)
	_reason_label.visible = _reason_label.text != ""

	# Without a background of its own, the end screen keeps the background of the season
	var picture: Texture2D = null
	if GameManager.has_won:
		picture = VICTORY_BACKGROUND
	elif DEFEAT_BACKGROUNDS.has(GameManager.end_reason):
		picture = DEFEAT_BACKGROUNDS[GameManager.end_reason]
	if picture != null:
		# A sprite sheet is as wide as 12 frames, any other picture is a still background
		if picture.get_width() == SeasonBackground.FRAME_WIDTH * SeasonBackground.COLUMNS:
			_background.use_sheet(picture)
		else:
			_background.use_picture(picture)

	# The box under the banner congratulates the player after a victory,
	# and gives an advice after a defeat with a known reason
	var box_text: String
	if GameManager.has_won:
		_advice_title_label.text = "Félicitations !"
		var period: String = "de l'année" if GameManager.selected_mode == GameManager.GameMode.YEAR else "du semestre"
		box_text = VICTORY_TEXT % period
	else:
		_advice_title_label.text = "Conseil pour la prochaine fois"
		box_text = _get_advice_text(GameManager.end_reason)
	_advice_label.text = box_text
	_advice_panel.visible = box_text != ""

	# We put the chosen highlighter color on the button
	Highlighter.apply(self)
	_menu_button.grab_focus()


# Returns the sentence written under the title for each end reason
func _get_reason_text(reason: String) -> String:
	match reason:
		GameManager.DEFEAT_RENT:
			return "Tu n'as pas pu payer ton loyer"
		GameManager.DEFEAT_DEPRESSION:
			return "Ta santé mentale a lâché"
		GameManager.DEFEAT_SCHOOL:
			return "Au contrôle de la semaine %d, ta scolarité était de %s/20 : il fallait au moins %d/20" % [
				GameManager.current_week, FridayTest.format_score(GameManager.get_last_test_score()), int(FridayTest.PASS_SCORE)]
		GameManager.DEFEAT_OQTF:
			return "Ton titre de séjour n'a pas été renouvelé à temps : tu as reçu une OQTF"
		_:
			return ""


# Sentence under the title after a victory: the school score at the last test of each semester
func _get_victory_text() -> String:
	var scores: Array[float] = GameManager.semester_scores.duplicate()
	scores.append(GameManager.get_last_test_score())
	if scores.size() == 1:
		return "Semestre validé : %s/20 de scolarité au dernier contrôle" % FridayTest.format_score(scores[0])
	var texts: Array[String] = []
	for index in range(scores.size()):
		texts.append("S%d : %s/20" % [index + 1, FridayTest.format_score(scores[index])])
	return "Année validée · " + " · ".join(texts)


# Returns the advice for the next game, depending on what made the player lose
func _get_advice_text(reason: String) -> String:
	match reason:
		GameManager.DEFEAT_RENT:
			return _get_rent_advice()
		GameManager.DEFEAT_DEPRESSION:
			return ("Ton moral dépend de ta %s et de tes %s, multipliés par ton %s. "
				+ "Ne sacrifie pas tes nuits pour réviser et garde du temps pour tes amis et pour souffler. "
				+ "Et dans la vraie vie, si ça ne va pas, parles-en à un proche ou au service de santé de ta fac.") % [
					_stat(StatType.Type.SOCIAL_LIFE), _stat(StatType.Type.LEISURE), _stat(StatType.Type.SLEEP)]
		GameManager.DEFEAT_SCHOOL:
			return ("Ta scolarité dépend de tes %s, multipliées par ta %s et ton %s. "
				+ "Chaque semaine, on oublie une partie de ce qu'on a appris : aller en cours et réviser régulièrement la font remonter avant le contrôle du vendredi.") % [
					_stat(StatType.Type.KNOWLEDGE), _stat(StatType.Type.METHODOLOGY), _stat(StatType.Type.ATTENDANCE)]
		# In real life, the renewal is asked on the ANEF website, 2 to 4 months before the end of the residence permit
		GameManager.DEFEAT_OQTF:
			return ("Sans titre de séjour valide, la préfecture peut te donner une OQTF : une obligation de quitter le territoire français. "
				+ "Le renouvellement se fait en deux étapes : un dossier en ligne sur le site de l'ANEF, puis un rendez-vous à la préfecture au moins une semaine après. "
				+ "Commence dès le début du semestre et garde de quoi payer le timbre fiscal. "
				+ "Dans la vraie vie, la demande se fait 2 à 4 mois avant la fin du titre, et le service international de ta fac ou une association peuvent t'aider.")
		_:
			return ""


# Returns the name of a stat written in color for the advice text
func _stat(type: StatType.Type) -> String:
	return "[color=%s]%s[/color]" % [STAT_COLOR, StatType.display_name(type).to_lower()]


# Goes back to the main menu
func _on_menu_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(MAIN_MENU_PATH)


# Advice after a defeat because of the rent: what is paid every 4 weeks, and what made the money go down
func _get_rent_advice() -> String:
	var cost: int = maxi(0, -GameManager.get_monthly_balance())
	var text: String = ("Garde toujours au moins %d € de côté pour ce qui part toutes les %d semaines. "
		+ "Attention aux abonnements de la boutique : ils sont prélevés en plus. ") % [cost, GameManager.RENT_FREQUENCY_WEEKS]
	if GameManager.is_scholarship_suspended:
		text += "Ta bourse CROUS a été suspendue après trop d'absences : aller en cours, c'est aussi garder ta bourse. "
	elif GameManager.is_scholarship_reduced:
		text += "Ta bourse a baissé parce que ta scolarité était trop basse au contrôle de mi-semestre. "
	return text + "Les petits boulots proposés pendant la semaine aident à remplir la caisse."
