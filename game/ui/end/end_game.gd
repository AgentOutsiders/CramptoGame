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
	menu_button.pressed.connect(_on_menu_pressed)

	# When the mouse goes on the button, it takes the focus so it gets highlighted
	menu_button.mouse_entered.connect(menu_button.grab_focus)

	if GameManager.has_won:
		title_label.text = "Victoire"
		title_label.add_theme_color_override("font_color", VICTORY_COLOR)
		reason_label.text = _get_victory_text()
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
		var period: String = "de l'année" if GameManager.selected_mode == GameManager.GameMode.YEAR else "du semestre"
		box_text = VICTORY_TEXT % period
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
			return "Tu n'as pas validé ton semestre : %s/20 de moyenne" % GameManager.format_average(GameManager.get_semester_average())
		GameManager.DEFEAT_OQTF:
			return "Ton titre de séjour n'a pas été renouvelé à temps : tu as reçu une OQTF"
		_:
			return ""


# Sentence under the title after a victory: the average of each semester
func _get_victory_text() -> String:
	var averages: Array[float] = GameManager.semester_averages.duplicate()
	averages.append(GameManager.get_semester_average())
	if averages.size() == 1:
		return "Semestre validé avec %s/20 de moyenne" % GameManager.format_average(averages[0])
	var texts: Array[String] = []
	for index in range(averages.size()):
		texts.append("S%d : %s/20" % [index + 1, GameManager.format_average(averages[index])])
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
			return ("Ta chance au contrôle du vendredi dépend de ta %s et de ta %s, multipliées par ta %s et ton %s. "
				+ "Aller en cours et réviser régulièrement font monter ces stats, et donc tes notes.") % [
					_stat(StatType.Type.SCIENTIFIC), _stat(StatType.Type.LITERATURE),
					_stat(StatType.Type.METHODOLOGY), _stat(StatType.Type.ATTENDANCE)]
		# TODO à vérifier : la demande de renouvellement se fait sur le site de l'ANEF, entre 4 et 2 mois avant la fin du titre de séjour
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
		text += "Ta bourse a baissé parce que ta moyenne était trop basse à mi-semestre. "
	return text + "Les petits boulots proposés pendant la semaine aident à remplir la caisse."
