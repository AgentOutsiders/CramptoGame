# Screen of the Friday test, between the Friday morning and the Friday evening
# First it shows the chance to get 10/20, which depends on the school stats of the player,
# then the player takes the test: the grade is stamped on the copy, and the report of the semester is updated
extends Control

# Ink colors on the paper: blue pen for the texts, green and red for a good or a bad grade
const INK_COLOR: Color = Color(0.11, 0.14, 0.3)
const SOFT_INK_COLOR: Color = Color(0.35, 0.4, 0.55)
const GAIN_COLOR: Color = Color(0.2, 0.55, 0.25)
const LOSS_COLOR: Color = Color(0.75, 0.2, 0.2)
# Red pen of the teacher, for the comment
const RED_PEN_COLOR: Color = Color(0.72, 0.13, 0.13)
const REPORT_FONT_SIZE: int = 20
# Times of the animations, in seconds
const CHANCE_COUNT_TIME: float = 0.8
const WRITING_TIME: float = 0.9
const STAMP_TIME: float = 0.35

@onready var week_label: Label = %WeekLabel
@onready var week_frieze: WeekFrieze = %WeekFrieze
@onready var money_tag: MoneyTag = %MoneyTag
# Deadline of the residence permit, under the money tag, only for the characters who must renew it
@onready var situation_tag: SituationTag = %SituationTag
@onready var papers_container: HBoxContainer = %PapersHBoxContainer
@onready var sheet_panel: PanelContainer = %SheetPanel
# Text above the big number: "Chance d'avoir la moyenne", then the comment of the teacher
@onready var chance_title_label: Label = %ChanceTitleLabel
# Big number in the middle of the copy: the chance before the test, then the grade
@onready var grade_label: Label = %GradeLabel
@onready var info_label: Label = %InfoLabel
@onready var report_title_label: Label = %ReportTitleLabel
@onready var grades_grid: GridContainer = %GradesGridContainer
@onready var average_label: Label = %AverageLabel
@onready var minimum_label: Label = %MinimumLabel
@onready var action_button: Button = %ActionButton
@onready var screen_intro: ScreenIntro = %ScreenIntro

# Chance to get 10/20 with the stats of the player, computed once when the screen opens
var chance: float = 0.0
# True once the test is done: the button then goes back to the Friday evening
var is_test_done: bool = false
# True while an animation runs, the button does nothing during this time
var is_busy: bool = false


func _ready() -> void:
	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)
	action_button.mouse_entered.connect(action_button.grab_focus)
	action_button.mouse_exited.connect(action_button.release_focus)
	action_button.pressed.connect(_on_action_pressed)

	# When the scene is started alone for a test, there is no game yet, so we create one on a Friday
	if GameManager.stats.is_empty():
		GameManager.selected_character = load("res://data/character/character1.tres")
		GameManager.stats = GameManager.make_start_stats(GameManager.selected_character)
		GameManager.start_week()
		GameManager.current_day = GameManager.TEST_DAY
		GameManager.current_slot = GameManager.DaySlot.EVENING

	# The header shows Friday, with the test as the moment of the day
	week_label.text = GameManager.get_week_text() + "\nVendredi après-midi"
	week_frieze.show_week([GameManager.TEST_DAY], GameManager.TEST_DAY, "contrôle")
	money_tag.show_money(GameManager.money)
	situation_tag.show_situation()
	situation_tag.place_under(money_tag)

	# The chance is written big, on a highlighter stroke
	chance = FridayTest.get_current_chance()
	grade_label.add_theme_stylebox_override("normal", _make_highlight_box(12))
	_write_chance(0.0)
	info_label.text = "Plus tes stats de scolarité sont hautes, plus tu as de chances d'avoir une bonne note."
	if GameManager.current_semester >= 2:
		info_label.text += " Au second semestre, les contrôles sont plus exigeants."
	_fill_report(false)

	# "Contrôle" is shown first, then the papers appear and the chance counts up to its value
	var nodes_to_reveal: Array[Control] = [papers_container, action_button, $ScoresButton]
	screen_intro.play("Contrôle", nodes_to_reveal)
	await screen_intro.finished
	_count_chance()


# The chance counts up from 0 to its value
func _count_chance() -> void:
	is_busy = true
	var counter: Tween = create_tween()
	counter.tween_method(_write_chance, 0.0, chance, CHANCE_COUNT_TIME).set_ease(Tween.EASE_OUT)
	await counter.finished
	is_busy = false


# Writes the chance to get 10/20, value is between 0 and 1
func _write_chance(value: float) -> void:
	grade_label.text = FridayTest.format_chance(value)


# Writes the grades of the semester on the report, and its average
# When has_new_grade is true, the last grade is the one of this week and gets a highlight
func _fill_report(has_new_grade: bool) -> void:
	for child in grades_grid.get_children():
		grades_grid.remove_child(child)
		child.queue_free()
	report_title_label.text = "Relevé de notes"
	if GameManager.selected_mode == GameManager.GameMode.YEAR:
		report_title_label.text += " · S%d" % GameManager.current_semester
	var grades: Array[int] = GameManager.test_grades
	for index in range(grades.size()):
		var week_text: String = "Semaine %d" % (index + 1)
		var grade_text: String = "%d/20" % grades[index]
		var color: Color = INK_COLOR if grades[index] >= FridayTest.PASS_GRADE else LOSS_COLOR
		grades_grid.add_child(_make_label(week_text, REPORT_FONT_SIZE, SOFT_INK_COLOR))
		var grade_value: Label = _make_label(grade_text, REPORT_FONT_SIZE, color)
		grade_value.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		grade_value.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		grades_grid.add_child(grade_value)
		if has_new_grade and index == grades.size() - 1:
			grade_value.add_theme_stylebox_override("normal", _make_highlight_box(0))
	if grades.is_empty():
		var empty_label: Label = _make_label("Pas encore de note.", REPORT_FONT_SIZE, SOFT_INK_COLOR)
		grades_grid.add_child(empty_label)

	_write_average()
	minimum_label.text = "Il faut %d/20 de moyenne en semaine %d pour valider le semestre." % [GameManager.SEMESTER_PASS_AVERAGE, GameManager.SEMESTER_DURATION_WEEKS]


# Writes the average of the semester: red under 10/20, green above
func _write_average() -> void:
	if not GameManager.has_test_grades():
		average_label.text = "Moyenne : -"
		average_label.add_theme_color_override("font_color", INK_COLOR)
		return
	var average: float = GameManager.get_semester_average()
	average_label.text = "Moyenne : %s/20" % GameManager.format_average(average)
	average_label.add_theme_color_override("font_color", GAIN_COLOR if average >= GameManager.SEMESTER_PASS_AVERAGE else LOSS_COLOR)


func _on_action_pressed() -> void:
	AudioManager.play_click()
	if is_busy:
		return
	if is_test_done:
		# Back to the day screen, for the Friday evening
		get_tree().change_scene_to_file(GameManager.DAY_SCENE_PATH)
		return
	_take_test()


# The player takes the test: the copy is written, then the grade is stamped in red pen
func _take_test() -> void:
	is_busy = true
	action_button.visible = false
	var grade: int = FridayTest.roll_grade(GameManager.stats, GameManager.current_semester)
	GameManager.record_test_grade(grade)

	# The copy shakes a bit while the player writes
	info_label.text = "Tu écris ta copie..."
	var writing: Tween = create_tween()
	sheet_panel.pivot_offset = sheet_panel.size / 2
	for step in range(6):
		writing.tween_property(sheet_panel, "rotation", 0.004 if step % 2 == 0 else -0.004, WRITING_TIME / 6.0)
	writing.tween_property(sheet_panel, "rotation", 0.0, 0.05)
	await writing.finished

	# The grade replaces the chance in the middle of the copy: it comes big and turned, then lands like a stamp
	grade_label.text = "%d/20" % grade
	# Green pen for a success, red pen under 10/20, with a circle of the same color
	var pen_color: Color = RED_PEN_COLOR if grade < FridayTest.PASS_GRADE else GAIN_COLOR
	grade_label.add_theme_color_override("font_color", pen_color)
	grade_label.add_theme_stylebox_override("normal", _make_circle_box(pen_color))
	grade_label.modulate.a = 0.0
	# We wait one frame so the label has the size of the grade, then it turns around its middle
	await get_tree().process_frame
	grade_label.pivot_offset = grade_label.size / 2
	grade_label.scale = Vector2(2.4, 2.4)
	grade_label.rotation = -0.3
	var stamp: Tween = create_tween().set_parallel(true)
	stamp.tween_property(grade_label, "modulate:a", 1.0, STAMP_TIME * 0.5)
	stamp.tween_property(grade_label, "scale", Vector2.ONE, STAMP_TIME).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	stamp.tween_property(grade_label, "rotation", -0.12, STAMP_TIME).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await stamp.finished
	AudioManager.play_click()

	# The comment of the teacher replaces the title of the chance, and the text under it explains where the semester is
	chance_title_label.text = FridayTest.get_comment(grade)
	chance_title_label.add_theme_color_override("font_color", RED_PEN_COLOR)
	info_label.text = _get_semester_text()
	_fill_report(true)
	_pop(average_label)

	is_test_done = true
	action_button.text = "Continuer"
	action_button.visible = true
	is_busy = false


# Text under the comment: where the average is compared to the minimum, and what is left
func _get_semester_text() -> String:
	var average: String = GameManager.format_average(GameManager.get_semester_average()) + "/20"
	var weeks_left: int = GameManager.SEMESTER_DURATION_WEEKS - GameManager.current_week
	var is_passing: bool = GameManager.get_semester_average() >= GameManager.SEMESTER_PASS_AVERAGE
	if weeks_left <= 0:
		if is_passing:
			return "C'était le dernier contrôle : avec %s de moyenne, ton semestre est validé." % average
		return "C'était le dernier contrôle : avec %s de moyenne, ton semestre n'est pas validé." % average
	var tests_left: String = "%d contrôle%s" % [weeks_left, "s" if weeks_left > 1 else ""]
	if is_passing:
		return "Ta moyenne est de %s. Encore %s avant la fin du semestre." % [average, tests_left]
	return "Attention : ta moyenne de %s est sous 10/20. Il reste %s pour remonter." % [average, tests_left]


# Small bounce of a label, to show that its value has changed
func _pop(label: Label) -> void:
	label.pivot_offset = label.size / 2
	var tween: Tween = create_tween()
	tween.tween_property(label, "scale", Vector2(1.2, 1.2), 0.12)
	tween.tween_property(label, "scale", Vector2.ONE, 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)


# Label written on the paper, without the margins of the theme
func _make_label(text: String, font_size: int, color: Color) -> Label:
	var label: Label = Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	return label


# Pen circle around the grade, like a teacher does on a copy
func _make_circle_box(color: Color) -> StyleBoxFlat:
	var box: StyleBoxFlat = StyleBoxFlat.new()
	box.bg_color = Color(0, 0, 0, 0)
	box.border_color = color
	box.set_border_width_all(4)
	box.set_corner_radius_all(48)
	box.content_margin_left = 20
	box.content_margin_right = 20
	box.content_margin_top = 12
	box.content_margin_bottom = 12
	return box


# Highlighter stroke behind a text, in the chosen color, like the names of the choices
# vertical_margin is the space above and under the text: 0 keeps the height of the line
func _make_highlight_box(vertical_margin: int) -> StyleBoxTexture:
	var box: StyleBoxTexture = StyleBoxTexture.new()
	box.texture = Highlighter.get_image("credits_highlight.png")
	box.texture_margin_left = 48
	box.texture_margin_right = 64
	box.content_margin_left = 24
	box.content_margin_right = 32
	box.content_margin_top = vertical_margin
	box.content_margin_bottom = vertical_margin
	return box
