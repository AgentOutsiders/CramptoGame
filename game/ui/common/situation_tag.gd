# Paper tag under the money tag with the rules that depend on the situation of the character:
# the deadline of the residence permit and its next step, and the state of the grant
# It is hidden for the characters without these rules, the details are shown on hover
extends PanelContainer
class_name SituationTag

# Colors of the texts: green when everything is fine, orange when it gets close, red when it is urgent or lost
const GOOD_COLOR: Color = Color(0.2, 0.55, 0.25)
const MEDIUM_COLOR: Color = Color(0.85, 0.45, 0.05)
const LOW_COLOR: Color = Color(0.75, 0.2, 0.2)
# Colors of the lines in the hover bubble, light so they can be read on its dark background
const DONE_COLOR: Color = Color(0.3, 0.85, 0.4)
const PENDING_COLOR: Color = Color(1, 0.45, 0.45)
const BUBBLE_TEXT_COLOR: Color = Color(0.85, 0.88, 0.95)
# Under this number of weeks left, the deadline of the residence permit is written in orange
const CLOSE_WEEKS: int = 2
# Space between the money tag and this tag
const GAP: float = 6.0
const APPOINTMENT_CHOICE_PATH: String = "res://data/choice/aller_a_la_prefecture.tres"

@onready var _deadline_container: HBoxContainer = %DeadlineHBoxContainer
@onready var _deadline_label: Label = %DeadlineLabel
@onready var _step_container: HBoxContainer = %StepHBoxContainer
@onready var _step_label: Label = %StepLabel
@onready var _scholarship_container: HBoxContainer = %ScholarshipHBoxContainer
@onready var _scholarship_label: Label = %ScholarshipLabel


# Writes the rows of the character, and hides the tag when no row is needed
func show_situation() -> void:
	_show_permit()
	_show_scholarship()
	visible = _deadline_container.visible or _scholarship_container.visible
	# A tooltip only shows when its text is not empty, the real content is made in _make_custom_tooltip
	tooltip_text = "details" if visible else ""


# Deadline of the residence permit and the next step to do
func _show_permit() -> void:
	_deadline_container.visible = GameManager.needs_residence_permit()
	_step_container.visible = _deadline_container.visible and not GameManager.is_permit_renewed
	if not _deadline_container.visible:
		return
	if GameManager.is_permit_renewed:
		_set_text(_deadline_label, "renouvelé", GOOD_COLOR)
		return

	var weeks_left: int = GameManager.get_permit_deadline_week() - GameManager.current_week
	if weeks_left <= 0:
		_set_text(_deadline_label, "cette sem.", LOW_COLOR)
	else:
		_set_text(_deadline_label, "fin sem. %d" % GameManager.get_permit_deadline_week(),
			MEDIUM_COLOR if weeks_left <= CLOSE_WEEKS else GOOD_COLOR)
	_step_label.text = _get_next_step_text()


# Next step of the renewal, as written on the tag
func _get_next_step_text() -> String:
	if GameManager.permit_file_week == 0 and GameManager.is_permit_file_by_parents():
		return "dossier (tes parents)"
	if GameManager.permit_file_week == 0:
		var needed: int = GameManager.get_permit_file_evenings()
		if needed > 1:
			return "dossier en ligne %d/%d" % [GameManager.permit_file_evenings, needed]
		return "dossier en ligne"
	if GameManager.current_week < GameManager.get_permit_appointment_week():
		return "préfecture sem. %d" % GameManager.get_permit_appointment_week()
	return "préfecture"


# State of the grant: the absences of the CROUS grant, the school score asked for the merit grant
func _show_scholarship() -> void:
	_scholarship_container.visible = GameManager.has_crous_scholarship() or GameManager.has_merit_scholarship()
	if not _scholarship_container.visible:
		return
	if GameManager.is_scholarship_suspended:
		_set_text(_scholarship_label, "suspendue", LOW_COLOR)
	elif GameManager.is_scholarship_reduced:
		_set_text(_scholarship_label, "réduite", LOW_COLOR)
	elif GameManager.has_crous_scholarship():
		var absences: int = GameManager.classes_skipped_this_semester
		var color: Color = GOOD_COLOR
		if absences >= GameManager.CROUS_MAX_ABSENCES - 1:
			color = LOW_COLOR
		elif absences >= GameManager.CROUS_MAX_ABSENCES - 2:
			color = MEDIUM_COLOR
		_set_text(_scholarship_label, "%d/%d absences" % [absences, GameManager.CROUS_MAX_ABSENCES], color)
	elif GameManager.current_week > GameManager.MERIT_REVIEW_WEEK:
		_set_text(_scholarship_label, "maintenue", GOOD_COLOR)
	else:
		# Orange while the school score of the moment would not be enough at the test of the review week
		var is_score_ok: bool = GameManager.get_school_score() >= GameManager.MERIT_MIN_SCORE
		_set_text(_scholarship_label, "scol. %d en sem. %d" % [int(GameManager.MERIT_MIN_SCORE), GameManager.MERIT_REVIEW_WEEK],
			GOOD_COLOR if is_score_ok else MEDIUM_COLOR)


func _set_text(label: Label, text: String, color: Color) -> void:
	label.text = text
	label.add_theme_color_override("font_color", color)


# Puts the tag right under another tag (the money tag or the week tag), with the same size
# It can still be taller when it has three lines to show
# We wait for the containers to place the other tag first
func place_under(target: Control) -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	custom_minimum_size = target.size
	reset_size()
	global_position = target.global_position + Vector2(0, target.size.y + GAP)


# Bubble shown on hover: the steps of the residence permit and the rules of the grant
func _make_custom_tooltip(_for_text: String) -> Object:
	var box: VBoxContainer = VBoxContainer.new()
	box.add_theme_constant_override("separation", 8)
	if GameManager.needs_residence_permit():
		_add_permit_lines(box)
	if GameManager.has_crous_scholarship() or GameManager.has_merit_scholarship():
		if box.get_child_count() > 0:
			box.add_child(_make_line(" ", BUBBLE_TEXT_COLOR))
		_add_scholarship_lines(box)
	return box


# The two steps of the renewal, done or not, and what happens if it is too late
func _add_permit_lines(box: VBoxContainer) -> void:
	box.add_child(_make_line("Pour renouveler ton titre de séjour :", BUBBLE_TEXT_COLOR))
	var is_file_sent: bool = GameManager.permit_file_week > 0
	var needed: int = GameManager.get_permit_file_evenings()
	var file_text: String = "fait" if is_file_sent else "à faire"
	if not is_file_sent and needed > 1:
		file_text = "%d/%d soirs" % [GameManager.permit_file_evenings, needed]
	var evenings_text: String = "le soir" if needed == 1 else "%d soirs" % needed
	if GameManager.is_permit_file_by_parents():
		evenings_text = "fait par tes parents"
		if not is_file_sent:
			file_text = "en cours"
	box.add_child(_make_line("  1. Dossier en ligne (%s) : %s" % [evenings_text, file_text],
		DONE_COLOR if is_file_sent else PENDING_COLOR))
	var appointment_text: String = "à faire"
	if GameManager.is_permit_renewed:
		appointment_text = "fait"
	elif is_file_sent and GameManager.current_week < GameManager.get_permit_appointment_week():
		appointment_text = "possible en semaine %d" % GameManager.get_permit_appointment_week()
	var price: int = -(load(APPOINTMENT_CHOICE_PATH) as Choice).get_money_impact()
	box.add_child(_make_line("  2. Préfecture (le matin, %d €) : %s" % [price, appointment_text],
		DONE_COLOR if GameManager.is_permit_renewed else PENDING_COLOR))
	if not GameManager.is_permit_renewed:
		box.add_child(_make_line("Sans titre de séjour valide après la semaine %d, c'est l'OQTF." % GameManager.get_permit_deadline_week(), BUBBLE_TEXT_COLOR))


# The amount of the grant and the rule that can make it go down
func _add_scholarship_lines(box: VBoxContainer) -> void:
	var amount: int = GameManager.selected_character.get_scholarship_amount()
	box.add_child(_make_line("%s : %d € toutes les %d semaines." % [GameManager.get_scholarship_name(), amount, GameManager.RENT_FREQUENCY_WEEKS], BUBBLE_TEXT_COLOR))
	if GameManager.has_crous_scholarship():
		var absences: int = GameManager.classes_skipped_this_semester
		if GameManager.is_scholarship_suspended:
			box.add_child(_make_line("  Suspendue jusqu'à la fin du semestre : %d cours séchés." % absences, PENDING_COLOR))
		else:
			box.add_child(_make_line("  Cours séchés ce semestre : %d/%d. À %d, elle est suspendue." % [absences, GameManager.CROUS_MAX_ABSENCES, GameManager.CROUS_MAX_ABSENCES],
				PENDING_COLOR if absences >= GameManager.CROUS_MAX_ABSENCES - 2 else DONE_COLOR))
		return
	if GameManager.is_scholarship_reduced:
		box.add_child(_make_line("  Réduite de moitié jusqu'à la fin du semestre.", PENDING_COLOR))
		return
	box.add_child(_make_line("  Il faut %d/20 de scolarité au contrôle de la semaine %d, sinon elle baisse de moitié." % [int(GameManager.MERIT_MIN_SCORE), GameManager.MERIT_REVIEW_WEEK], BUBBLE_TEXT_COLOR))
	if GameManager.current_week <= GameManager.MERIT_REVIEW_WEEK:
		var score: float = GameManager.get_school_score()
		box.add_child(_make_line("  Ta scolarité : %s/20" % FridayTest.format_score(score),
			DONE_COLOR if score >= GameManager.MERIT_MIN_SCORE else PENDING_COLOR))


# One line of text of the hover bubble
func _make_line(text: String, color: Color) -> Label:
	var label: Label = Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", 20)
	label.add_theme_color_override("font_color", color)
	return label
