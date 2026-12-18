# Screen shown after the character select: it explains how to win with the scores of the chosen character
# The explanations are on 4 pages: school results, mood, situation and what changes each week
# The start button stays greyed until the player has seen every page
extends Control

const CHARACTER_SELECT_PATH: String = "res://ui/character/character_select.tscn"
const TUTORIAL_PATH: String = "res://ui/tutorial/tutorial.tscn"
# Width of each page, their height is the height of the biggest page
const PAGE_WIDTH: float = 1150.0
# Colors of the table of what changes each week
const STAT_NAME_COLOR: String = "#5fa8ff"
const HEADER_BACKGROUND: String = "#1d2a4d"
const ROW_BACKGROUND: String = "#141e3a"
const APPOINTMENT_CHOICE_PATH: String = "res://data/choice/aller_a_la_prefecture.tres"
const JOB_CHOICE_PATH: String = "res://data/choice/travailler.tres"
# Colors of the amounts: green when the player earns money, red when they pay
const GAIN_COLOR: String = "#6fdc7f"
const LOSS_COLOR: String = "#ff7a7a"
const TITLE_COLOR: String = "#ffffff"
# Short blank line between two parts of the text
const PARAGRAPH_GAP: String = "\n[font_size=8] [/font_size]\n"
# Space on the left of the names of the money table, and between the names and the amounts
const NAME_LEFT_PADDING: int = 20
const NAME_RIGHT_PADDING: int = 12
# A few pixels kept free so a name never touches its amount
const WIDTH_MARGIN: float = 4.0
# Space between the border of a page and its content, on the left and on the right
const BOX_MARGIN: float = 28.0

# True once the player has seen every page, so the start button is not greyed again when they come back from the tutorial
# A static variable keeps its value when the scene is loaded again
static var has_seen_all_pages: bool = false

@onready var _scores_panel: ScoresPanel = %ScoresPanel
@onready var _money_panel: PanelContainer = %MoneyPanel
@onready var _situation_label: RichTextLabel = %SituationRichTextLabel
@onready var _balance_label: Label = %BalanceLabel
@onready var _weekly_panel: PanelContainer = %WeeklyPanel
@onready var _weekly_label: RichTextLabel = %WeeklyRichTextLabel
@onready var _carousel: PageCarousel = %PageCarousel
@onready var _pages_container: MarginContainer = %PagesContainer
@onready var _back_button: Button = %BackButton
@onready var _start_button: Button = %StartButton


func _ready() -> void:
	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)

	# When the mouse goes on a button it gets highlighted, and when it leaves it is not anymore
	_back_button.mouse_entered.connect(_back_button.grab_focus)
	_back_button.mouse_exited.connect(_back_button.release_focus)
	_start_button.mouse_entered.connect(_start_button.grab_focus)
	_start_button.mouse_exited.connect(_start_button.release_focus)

	# When a button is pressed, we call its function written below
	_back_button.pressed.connect(_on_back_pressed)
	_start_button.pressed.connect(_on_start_pressed)

	# The text about the balance goes under the mood, at the end of its column
	var columns: HBoxContainer = _scores_panel.get_columns()
	var mood_column: VBoxContainer = columns.get_child(1).get_child(0)
	_balance_label.reparent(mood_column)

	# The two boxes of the scores panel go in the container of the pages, with the money box and the box of each week
	# Only the current page is visible, and the panel takes its height
	var pages: Array[Control] = [columns.get_child(0), columns.get_child(1), _money_panel, _weekly_panel]
	for page in pages:
		page.reparent(_pages_container)
		page.custom_minimum_size = Vector2(PAGE_WIDTH, 0)
	# The scores panel is now empty, we hide it
	_scores_panel.visible = false

	# The start button is greyed until every page has been seen
	_start_button.disabled = not has_seen_all_pages
	# When the player has seen the last page not seen yet, we call _on_all_pages_seen
	_carousel.all_pages_seen.connect(_on_all_pages_seen)
	_carousel.set_pages(pages)
	_weekly_label.text = _get_weekly_text()

	var character: CharacterData = GameManager.selected_character
	if character == null:
		# The scene was started alone for a test, we take the first character
		character = load("res://data/character/character1.tres")
		GameManager.selected_character = character
	_show_character(character)


# Shows the two scores of the chosen character at the start of the game
func _show_character(character: CharacterData) -> void:
	# We show the two scores of the character with the stats used to compute them
	_scores_panel.set_values(GameManager.make_start_stats(character))

	# The label takes the width of the page, without the margins of the box
	# The long names of the money lines are cut to fit their column, so each amount stays on the last line of its name
	var label_width: float = PAGE_WIDTH - BOX_MARGIN * 2
	var name_width: float = label_width - NAME_LEFT_PADDING - NAME_RIGHT_PADDING - _get_amounts_width(character) - WIDTH_MARGIN
	_situation_label.text = _get_money_text(character, name_width) + PARAGRAPH_GAP + _get_rules_text(character)


# Goes back to the character select
func _on_back_pressed() -> void:
	AudioManager.play_click()
	# The player may choose another character, so the pages must be read again
	has_seen_all_pages = false
	get_tree().change_scene_to_file(CHARACTER_SELECT_PATH)


# Every page has been seen: the player can start
func _on_all_pages_seen() -> void:
	has_seen_all_pages = true
	_start_button.disabled = false


# Goes to the tutorial, the game starts after it
func _on_start_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(TUTORIAL_PATH)


# Table of what changes alone at the start of each week, with the numbers of the game manager
func _get_weekly_text() -> String:
	var knowledge: String = _get_stat_names(GameManager.KNOWLEDGE_STATS)
	var habits: String = _get_stat_names(GameManager.HABIT_STATS)
	var decaying: String = _get_stat_names(GameManager.DECAYING_STATS)
	var sleep: String = _get_stat_names([StatType.Type.SLEEP])
	var forget_percent: int = int(GameManager.KNOWLEDGE_FORGET_RATE * 100)
	var return_percent: int = int(GameManager.HABIT_RETURN_RATE * 100)
	var base: int = int(GameManager.KNOWLEDGE_BASE)
	var normal: String = ("x%.2f" % GameManager.HABIT_NORMAL).replace(".", ",")
	var decay: String = str(GameManager.WEEKLY_STAT_DECAY).replace(".", ",")

	var text: String = "[table=3]"
	text += _make_weekly_row("[color=#ffffff]Stat[/color]", "[color=#ffffff]Chaque semaine[/color]", "[color=#ffffff]Ce que ça veut dire[/color]", HEADER_BACKGROUND)
	text += _make_weekly_row(knowledge, "Elles perdent %d\u00a0%% de ce qu'elles ont au-dessus de %d" % [forget_percent, base],
		"On oublie ce qu'on ne révise pas : sans travail, elles redescendent vers %d." % base, ROW_BACKGROUND)
	text += _make_weekly_row(habits, "Elles reviennent de %d\u00a0%% vers %s" % [return_percent, normal],
		"Les bonnes habitudes doivent être entretenues.", "")
	text += _make_weekly_row(decaying, "Elles perdent %s point" % decay,
		"On voit un peu moins ses amis et on a moins de temps pour se détendre.", ROW_BACKGROUND)
	text += _make_weekly_row(sleep, "Il ne change pas tout seul",
		"Seuls tes choix le font bouger.", "")
	return text + "[/table]"


# Names of some stats, in blue and separated by a comma: "Méthodologie, Assiduité"
func _get_stat_names(types: Array) -> String:
	var names: Array[String] = []
	for type in types:
		names.append(StatType.display_name(type))
	return "[color=%s]%s[/color]" % [STAT_NAME_COLOR, ", ".join(names)]


# One row of the table of each week, with a background color when it is given
# The third column is the widest, because its texts are the longest
func _make_weekly_row(stat: String, change: String, meaning: String, background: String) -> String:
	var cell_start: String = "[cell padding=14,8,14,8"
	if background != "":
		cell_start += " bg=" + background
	return "%s expand=2]%s[/cell]%s expand=3]%s[/cell]%s expand=3]%s[/cell]" % [cell_start, stat, cell_start, change, cell_start, meaning]


# Money at the start, then what is paid and earned every 4 weeks, with the total
# name_width is the width of the column of the names, under 0 the names are not cut
func _get_money_text(character: CharacterData, name_width: float) -> String:
	var text: String = "[color=%s]Au départ : %d €[/color]\n" % [TITLE_COLOR, character.get_starting_money()]
	text += "[color=%s]Toutes les %d semaines :[/color]" % [TITLE_COLOR, GameManager.RENT_FREQUENCY_WEEKS]
	# A table with two columns: the names on the left, the amounts on the right
	text += "\n[table=2]"
	var total: int = 0
	for line in GameManager.get_situation_lines(character, false):
		total += line[1]
		text += _make_row(line[0] + "\u00a0:", _format_amount(line[1]), name_width)
	text += _make_row("[color=%s]Total :[/color]" % TITLE_COLOR, _format_amount(total), -1.0)
	return text + "[/table]"


# One row of the money table, with a small space on the left of the name and between the two columns
# When the name is cut on several lines, the amount goes down to its last line
func _make_row(name: String, amount: String, name_width: float) -> String:
	var name_lines: PackedStringArray = _cut_text(name, name_width)
	var amount_text: String = "\n".repeat(name_lines.size() - 1) + amount
	return "[cell expand=1 padding=%d,0,%d,0]%s[/cell][cell]%s[/cell]" % [NAME_LEFT_PADDING, NAME_RIGHT_PADDING, "\n".join(name_lines), amount_text]


# Cuts a text in lines that are not wider than the given width, word by word
func _cut_text(text: String, width: float) -> PackedStringArray:
	if width <= 0.0:
		return PackedStringArray([text])
	var font: Font = _situation_label.get_theme_font("normal_font")
	var font_size: int = _situation_label.get_theme_font_size("normal_font_size")
	var lines: PackedStringArray = []
	var line: String = ""
	for word in text.split(" "):
		var longer_line: String = word if line == "" else line + " " + word
		if line != "" and font.get_string_size(longer_line, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x > width:
			lines.append(line)
			line = word
		else:
			line = longer_line
	lines.append(line)
	return lines


# Width of the widest amount of the money table, it is the width of the column of the amounts
func _get_amounts_width(character: CharacterData) -> float:
	var font: Font = _situation_label.get_theme_font("normal_font")
	var font_size: int = _situation_label.get_theme_font_size("normal_font_size")
	var width: float = 0.0
	var total: int = 0
	var amounts: Array[int] = []
	for line in GameManager.get_situation_lines(character, false):
		amounts.append(line[1])
		total += line[1]
	amounts.append(total)
	for amount in amounts:
		width = maxf(width, font.get_string_size("%+d\u00a0€" % amount, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x)
	return width


# Writes an amount in green with a + when it is earned, in red when it is paid
func _format_amount(amount: int) -> String:
	if amount > 0:
		return "[color=%s]+%d\u00a0€[/color]" % [GAIN_COLOR, amount]
	if amount < 0:
		return "[color=%s]%d\u00a0€[/color]" % [LOSS_COLOR, amount]
	return "0\u00a0€"


# The rules that come from the situation of the character, one line each
func _get_rules_text(character: CharacterData) -> String:
	var rules: Array[String] = []
	if character.get_rent_payer() == Situation.RENT_PAID_BY_PARENTS_VALUE:
		rules.append("Tes parents paient ton loyer : travailler n'est pas une obligation.")
	elif character.get_rent_payer() == Situation.RENT_LIVES_WITH_PARENTS:
		rules.append("Tu vis en famille : le soir, on compte aussi sur toi.")
	elif character.get_rent_payer() == Situation.RENT_HOST_FAMILY:
		rules.append("Famille d'accueil : tes parents en paient une partie, le reste est pour toi.")
	if character.get_scholarship() == CharacterData.SCHOLARSHIP_HOUSING:
		rules.append("Colocation : l'aide au logement paie une partie du loyer, le reste est pour toi.")
	if character.has_job():
		var pay: int = (load(JOB_CHOICE_PATH) as Choice).get_money_impact()
		rules.append("Job fixe le soir : %d € par service." % pay)
	if character.get_nationality() == Situation.NATIONALITY_OUTSIDE_EU:
		rules.append("Hors UE : %d travaux au plus par semaine." % GameManager.MAX_WORK_SLOTS_PER_WEEK)
	if character.get_scholarship() == CharacterData.SCHOLARSHIP_CROUS:
		rules.append("Bourse CROUS : suspendue jusqu'à la fin du semestre au %de cours séché." % GameManager.CROUS_MAX_ABSENCES)
	elif character.get_scholarship() == CharacterData.SCHOLARSHIP_MERIT:
		rules.append("Bourse au mérite : %d/20 de scolarité exigée au contrôle de la semaine %d, sinon elle baisse de moitié." % [
			int(GameManager.MERIT_MIN_SCORE), GameManager.MERIT_REVIEW_WEEK])
	if character.has_long_commute():
		rules.append("Une heure de trajet : chaque cours te coûte du sommeil.")
	if character.is_learning_french():
		rules.append("Tu apprends le français : réviser et remplir des papiers te prend plus de temps.")
	if character.get_residence_permit_week() > 0 and character.get_permit_file_by_parents_week() > 0:
		var price: int = -(load(APPOINTMENT_CHOICE_PATH) as Choice).get_money_impact()
		rules.append(("Titre de séjour : il expire fin semaine %d. Tes parents envoient ton dossier en ligne en semaine %d : "
			+ "à toi d'aller à la préfecture un matin, une semaine après au moins (%d\u00a0€). Sinon, OQTF.") % [
				character.get_residence_permit_week(), character.get_permit_file_by_parents_week(), price])
	elif character.get_residence_permit_week() > 0:
		var price: int = -(load(APPOINTMENT_CHOICE_PATH) as Choice).get_money_impact()
		var evenings: String = "deux soirs" if character.is_learning_french() else "un soir"
		rules.append(("Titre de séjour : il expire fin semaine %d. Dossier en ligne (%s), "
			+ "puis préfecture un matin, une semaine après au moins (%d\u00a0€). Sinon, OQTF.") % [character.get_residence_permit_week(), evenings, price])
	elif character.get_nationality() == Situation.NATIONALITY_EU:
		rules.append("Citoyens de l'UE : pas de titre de séjour à renouveler.")
	rules.append("Sans argent pour payer, la partie s'arrête.")
	return "• " + "\n• ".join(rules)
