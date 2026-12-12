# Screen shown after the character select: it explains how to win with the scores of the chosen character
extends Control

const CHARACTER_SELECT_PATH: String = "res://ui/character/character_select.tscn"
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

@onready var scores_panel: ScoresPanel = %ScoresPanel
@onready var money_panel: PanelContainer = %MoneyPanel
@onready var situation_label: RichTextLabel = %SituationRichTextLabel
@onready var back_button: Button = %BackButton
@onready var start_button: Button = %StartButton


func _ready() -> void:
	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)

	# When the mouse goes on a button it gets highlighted, and when it leaves it is not anymore
	back_button.mouse_entered.connect(back_button.grab_focus)
	back_button.mouse_exited.connect(back_button.release_focus)
	start_button.mouse_entered.connect(start_button.grab_focus)
	start_button.mouse_exited.connect(start_button.release_focus)

	# When a button is pressed, we call its function written below
	back_button.pressed.connect(_on_back_pressed)
	start_button.pressed.connect(_on_start_pressed)

	# The money box becomes the third column, next to the school results and the mood
	money_panel.reparent(scores_panel.get_columns())

	var character: CharacterData = GameManager.selected_character
	if character == null:
		# The scene was started alone for a test, we take the first character
		character = load("res://data/character/character1.tres")
		GameManager.selected_character = character
	show_character(character)


# Shows the two scores of the chosen character at the start of the game
func show_character(character: CharacterData) -> void:
	# We show the two scores of the character with the stats used to compute them
	scores_panel.set_values(GameManager.make_start_stats(character))

	# A first text, to let the containers give the label its real width
	situation_label.text = _get_money_text(character, -1.0) + PARAGRAPH_GAP + _get_rules_text(character)
	await get_tree().process_frame
	await get_tree().process_frame
	# Then the long names of the money lines are cut to fit their column, so each amount stays on the last line of its name
	var name_width: float = situation_label.size.x - NAME_LEFT_PADDING - NAME_RIGHT_PADDING - _get_amounts_width(character) - WIDTH_MARGIN
	situation_label.text = _get_money_text(character, name_width) + PARAGRAPH_GAP + _get_rules_text(character)


# Goes back to the character select
func _on_back_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(CHARACTER_SELECT_PATH)


# Starts the game with the chosen character
func _on_start_pressed() -> void:
	AudioManager.play_click()
	GameManager.start_new_run(GameManager.selected_character, GameManager.selected_mode)


# Money at the start, then what is paid and earned every 4 weeks, with the total
# name_width is the width of the column of the names, under 0 the names are not cut
func _get_money_text(character: CharacterData, name_width: float) -> String:
	var text: String = "[color=%s]Au départ : %d €[/color]\n" % [TITLE_COLOR, character.starting_money]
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
	var font: Font = situation_label.get_theme_font("normal_font")
	var font_size: int = situation_label.get_theme_font_size("normal_font_size")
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
	var font: Font = situation_label.get_theme_font("normal_font")
	var font_size: int = situation_label.get_theme_font_size("normal_font_size")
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
	if character.rent_payer == Situation.RENT_PAID_BY_PARENTS_VALUE:
		rules.append("Tes parents paient ton loyer : travailler n'est pas une obligation.")
	elif character.rent_payer == Situation.RENT_LIVES_WITH_PARENTS:
		rules.append("Tu vis en famille : le soir, on compte aussi sur toi.")
	if character.has_job:
		var pay: int = (load(JOB_CHOICE_PATH) as Choice).get_money_impact()
		rules.append("Job du soir : %d € par service." % pay)
	if character.nationality == Situation.NATIONALITY_OUTSIDE_EU:
		rules.append("Hors UE : %d travaux au plus par semaine." % GameManager.MAX_WORK_SLOTS_PER_WEEK)
	if character.scholarship == CharacterData.SCHOLARSHIP_CROUS:
		rules.append("Bourse CROUS : suspendue jusqu'à la fin du semestre au %de cours séché." % GameManager.CROUS_MAX_ABSENCES)
	elif character.scholarship == CharacterData.SCHOLARSHIP_MERIT:
		rules.append("Bourse au mérite : %d/20 de moyenne exigée fin semaine %d, sinon elle baisse de moitié." % [
			int(GameManager.MERIT_MIN_AVERAGE), GameManager.MERIT_REVIEW_WEEK])
	if character.has_long_commute:
		rules.append("Une heure de trajet : chaque cours te coûte du sommeil.")
	if character.is_learning_french:
		rules.append("Tu apprends le français : réviser et remplir des papiers te prend plus de temps.")
	if character.residence_permit_week > 0:
		var price: int = -(load(APPOINTMENT_CHOICE_PATH) as Choice).get_money_impact()
		var evenings: String = "deux soirs" if character.is_learning_french else "un soir"
		rules.append(("Titre de séjour : il expire fin semaine %d. Dossier en ligne (%s), "
			+ "puis préfecture un matin, une semaine après au moins (%d\u00a0€). Sinon, OQTF.") % [character.residence_permit_week, evenings, price])
	elif character.nationality == Situation.NATIONALITY_EU:
		rules.append("Citoyens de l'UE : pas de titre de séjour à renouveler.")
	rules.append("Sans argent pour payer, la partie s'arrête.")
	return "• " + "\n• ".join(rules)
