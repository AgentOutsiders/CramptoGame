# Screen of the Friday test, between the Friday morning and the Friday evening
# The school score of the player stays hidden until they take the test
# Then the score is written on the copy, with the result stamped under it:
# the test is passed with at least 10/20, otherwise the game is lost
extends Control

# Ink colors on the paper: blue pen for the texts, green and red for a good or a bad grade
const INK_COLOR: Color = Color(0.11, 0.14, 0.3)
const SOFT_INK_COLOR: Color = Color(0.35, 0.4, 0.55)
const GAIN_COLOR: Color = Color(0.2, 0.55, 0.25)
const LOSS_COLOR: Color = Color(0.75, 0.2, 0.2)
# Red pen of the teacher, for a failed test
const RED_PEN_COLOR: Color = Color(0.72, 0.13, 0.13)
const REPORT_FONT_SIZE: int = 22
# Space between two lines of the paper images, in pixels
const PAPER_LINE_SPACING: int = 28
# Times of the animations, in seconds
const SCORE_COUNT_TIME: float = 0.8
const WRITING_TIME: float = 0.9
const STAMP_TIME: float = 0.35

@onready var week_label: Label = %WeekLabel
@onready var week_frieze: WeekFrieze = %WeekFrieze
@onready var money_tag: MoneyTag = %MoneyTag
# Deadline of the residence permit, under the money tag, only for the characters who must renew it
@onready var situation_tag: SituationTag = %SituationTag
@onready var papers_container: HBoxContainer = %PapersHBoxContainer
@onready var sheet_panel: PanelContainer = %SheetPanel
@onready var report_panel: PanelContainer = %ReportPanel
# Big number in the middle of the copy: "?/20" before the test, then the school score
@onready var grade_label: Label = %GradeLabel
# Stamp under the score once the test is done: "Réussi" or "Échec"
@onready var result_label: Label = %ResultLabel
@onready var info_label: Label = %InfoLabel
@onready var report_title_label: Label = %ReportTitleLabel
@onready var grades_grid: GridContainer = %GradesGridContainer
@onready var average_label: Label = %AverageLabel
@onready var minimum_label: Label = %MinimumLabel
@onready var action_button: Button = %ActionButton
@onready var screen_intro: ScreenIntro = %ScreenIntro

# School score of the player, known once the test is done
var score: float = 0.0
# True once the test is done: the button then goes back to the Friday evening, or to the end screen
var is_test_done: bool = false
# True when the test is passed
var is_test_passed: bool = false
# True while an animation runs, the button does nothing during this time
var is_busy: bool = false
# Height of each paper given in the scene, before it is fitted to its lines
var paper_base_heights: Dictionary = {}


func _ready() -> void:
	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)
	action_button.mouse_entered.connect(action_button.grab_focus)
	action_button.mouse_exited.connect(action_button.release_focus)
	action_button.pressed.connect(_on_action_pressed)
	# The papers keep a height where their lines stay regular down to the bottom
	for paper: PanelContainer in [sheet_panel, report_panel]:
		paper_base_heights[paper] = paper.custom_minimum_size.y
		var content: Control = paper.get_child(0)
		content.minimum_size_changed.connect(_fit_paper_lines.bind(paper), CONNECT_DEFERRED)
		_fit_paper_lines(paper)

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

	# The school score stays hidden until the test: the copy shows "?/20" on a highlighter stroke
	grade_label.text = "?/20"
	grade_label.add_theme_stylebox_override("normal", _make_highlight_box(12))
	# The stamp keeps its place under the score, but it is invisible until the result
	result_label.modulate.a = 0.0
	info_label.text = "Il faut au moins %d/20 de scolarité pour réussir le contrôle. Sinon, la partie s'arrête." % int(FridayTest.PASS_SCORE)
	_fill_report(false)

	# "Contrôle" is shown first, then the papers appear
	var nodes_to_reveal: Array[Control] = [papers_container, action_button, $ScoresButton]
	screen_intro.play("Contrôle", nodes_to_reveal)


# Writes a school score out of 20
func _write_score(value: float) -> void:
	grade_label.text = FridayTest.format_score(value) + "/20"


# Writes the school score of each test of the semester on the report
# When has_new_score is true, the last score is the one of this week and gets a highlight
func _fill_report(has_new_score: bool) -> void:
	for child in grades_grid.get_children():
		grades_grid.remove_child(child)
		child.queue_free()
	report_title_label.text = "Relevé des contrôles"
	if GameManager.selected_mode == GameManager.GameMode.YEAR:
		report_title_label.text += " · S%d" % GameManager.current_semester
	var scores: Array[float] = GameManager.test_scores
	for index in range(scores.size()):
		var week_text: String = "Semaine %d" % (index + 1)
		var score_text: String = FridayTest.format_score(scores[index]) + "/20"
		var color: Color = INK_COLOR if FridayTest.is_passing(scores[index]) else LOSS_COLOR
		grades_grid.add_child(_make_label(week_text, REPORT_FONT_SIZE, SOFT_INK_COLOR))
		var score_value: Label = _make_label(score_text, REPORT_FONT_SIZE, color)
		# The column takes the free space, but the score keeps the width of its text at the right,
		# so the highlight of the new score is only behind the score
		score_value.size_flags_horizontal = Control.SIZE_EXPAND | Control.SIZE_SHRINK_END
		if has_new_score and index == scores.size() - 1:
			score_value.add_theme_stylebox_override("normal", _make_report_highlight_box())
		grades_grid.add_child(score_value)
	if scores.is_empty():
		var empty_label: Label = _make_label("Pas encore de contrôle.", REPORT_FONT_SIZE, SOFT_INK_COLOR)
		grades_grid.add_child(empty_label)

	# The number of tests passed, out of the tests of the semester
	average_label.text = "Contrôles réussis : %d/%d" % [_count_passed(scores), GameManager.SEMESTER_DURATION_WEEKS]
	average_label.add_theme_color_override("font_color", INK_COLOR)
	minimum_label.text = "Chaque vendredi, il faut au moins %d/20 de scolarité." % int(FridayTest.PASS_SCORE)


# Number of tests passed in the given scores
func _count_passed(scores: Array[float]) -> int:
	var count: int = 0
	for value in scores:
		if FridayTest.is_passing(value):
			count += 1
	return count


func _on_action_pressed() -> void:
	AudioManager.play_click()
	if is_busy:
		return
	if is_test_done:
		if is_test_passed:
			# Back to the day screen, for the Friday evening
			get_tree().change_scene_to_file(GameManager.DAY_SCENE_PATH)
		else:
			# The school score was under the minimum: the game is lost
			GameManager.end_run(false, GameManager.DEFEAT_SCHOOL)
		return
	_take_test()


# The player takes the test: the copy is written, the score counts up, then the result is stamped in green or red pen
func _take_test() -> void:
	is_busy = true
	action_button.visible = false
	is_test_passed = GameManager.take_friday_test()
	score = GameManager.get_last_test_score()

	# The copy shakes a bit while the player writes
	info_label.text = "Tu écris ta copie..."
	var writing: Tween = create_tween()
	sheet_panel.pivot_offset = sheet_panel.size / 2
	for step in range(6):
		writing.tween_property(sheet_panel, "rotation", 0.004 if step % 2 == 0 else -0.004, WRITING_TIME / 6.0)
	writing.tween_property(sheet_panel, "rotation", 0.0, 0.05)
	await writing.finished

	# The school score counts up from 0 to its value
	var counter: Tween = create_tween()
	counter.tween_method(_write_score, 0.0, score, SCORE_COUNT_TIME).set_ease(Tween.EASE_OUT)
	await counter.finished

	# The result comes under the score: it comes big and turned, then lands like a stamp
	result_label.text = "Réussi" if is_test_passed else "Échec"
	# Green pen for a success, red pen under 10/20, with a circle of the same color
	var pen_color: Color = GAIN_COLOR if is_test_passed else RED_PEN_COLOR
	result_label.add_theme_color_override("font_color", pen_color)
	result_label.add_theme_stylebox_override("normal", _make_circle_box(pen_color))
	# We wait one frame so the label has the size of the result, then it turns around its middle
	await get_tree().process_frame
	result_label.pivot_offset = result_label.size / 2
	result_label.scale = Vector2(2.4, 2.4)
	result_label.rotation = -0.3
	var stamp: Tween = create_tween().set_parallel(true)
	stamp.tween_property(result_label, "modulate:a", 1.0, STAMP_TIME * 0.5)
	stamp.tween_property(result_label, "scale", Vector2.ONE, STAMP_TIME).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	stamp.tween_property(result_label, "rotation", -0.12, STAMP_TIME).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await stamp.finished
	AudioManager.play_click()

	# The text under the stamp explains where the semester is
	info_label.text = _get_semester_text()
	_fill_report(true)
	_pop(average_label)

	is_test_done = true
	action_button.text = "Continuer"
	action_button.visible = true
	is_busy = false


# Text under the stamp: the minimum when the test is failed, otherwise the tests left in the semester
func _get_semester_text() -> String:
	if not is_test_passed:
		return "Il fallait au moins %d/20 de scolarité : la partie s'arrête." % int(FridayTest.PASS_SCORE)
	var weeks_left: int = GameManager.SEMESTER_DURATION_WEEKS - GameManager.current_week
	if weeks_left <= 0:
		return "C'était le dernier contrôle : ton semestre est validé."
	var tests_left: String = "%d contrôle%s" % [weeks_left, "s" if weeks_left > 1 else ""]
	return "Encore %s avant la fin du semestre." % tests_left


# The middle of a paper image is repeated to fill the paper. When its height is not a whole number of lines,
# the last line is cut and sticks to the bottom one: the paper is then made a bit taller
# The height comes from the height of the scene and from the content, so the paper can also get smaller again
func _fit_paper_lines(paper: PanelContainer) -> void:
	var box: StyleBoxTexture = paper.get_theme_stylebox("panel") as StyleBoxTexture
	if box == null:
		return
	var content: Control = paper.get_child(0)
	var height: float = maxf(paper_base_heights[paper], content.get_combined_minimum_size().y + box.get_minimum_size().y)
	var fixed_height: float = box.texture_margin_top + box.texture_margin_bottom
	var line_count: int = ceili((height - fixed_height) / PAPER_LINE_SPACING)
	paper.custom_minimum_size.y = line_count * PAPER_LINE_SPACING + fixed_height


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


# Pen circle around the result, like a teacher does on a copy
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


# Highlighter stroke behind the new score of the report
# The ends of the highlighter image are transparent (32 px on the left, 40 px on the right),
# so the stroke is drawn a bit wider and taller than the score, without moving it
func _make_report_highlight_box() -> StyleBoxTexture:
	var box: StyleBoxTexture = _make_highlight_box(0)
	box.content_margin_left = 0
	box.content_margin_right = 0
	box.expand_margin_left = 36
	box.expand_margin_right = 44
	box.expand_margin_top = 4
	box.expand_margin_bottom = 4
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
