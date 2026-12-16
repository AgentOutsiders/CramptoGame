# Panel that shows the two scores that decide the game: school score and mood
# Each score is computed from the stats under it
# The school score is out of 20 and is checked at each Friday test, the mood is out of 100 and is checked all the time
# It can also show what a choice would change, so the player sees why the game could be lost
extends VBoxContainer
class_name ScoresPanel

# Size of the texts and the bars, smaller values are used in the event popup
@export var score_font_size: int = 28
@export var stat_font_size: int = 22
@export var bar_width: float = 300.0
# Width of the value column, big enough for "100 → 100" so nothing moves during a preview
@export var value_width: float = 230.0
# Thickness of the score bars and of the stat bars
@export var score_bar_height: float = 28.0
@export var stat_bar_height: float = 16.0
# Space between two rows of bars
@export var row_spacing: int = 10
# Space between the school results and the mood, when they are one under the other
@export var section_spacing: int = 8
# true: the two scores are shown in two columns, side by side
@export var side_by_side: bool = false
# Texts shown under each score in the two columns mode, nothing is shown when empty
@export_multiline var school_text: String = ""
@export_multiline var mood_text: String = ""
# Icons of the two columns mode: next to each title, and next to each explanation
@export var school_icon: Texture2D
@export var mood_icon: Texture2D
@export var info_icon: Texture2D
# Width of each framed column in the two columns mode, so the two have the same size
@export var column_width: float = 0.0
# Width of the stat bars compared to the score bar, 0.8 makes them a bit smaller
@export var stat_bar_ratio: float = 1.0
# Space on the left of the stat names, to show they are inside the score
@export var stat_indent: int = 32
# Look of the framed columns in the two columns mode: the first for the school results, the second for the mood
# A light border is used when empty
@export var column_styles: Array[StyleBox] = []
# true: the bars move smoothly to their new values, used when the character changes
@export var animate_bars: bool = false

# Colors of a score: green when it is safe, orange when it is close to the limit, red under the limit
const SAFE_COLOR: Color = Color(0.3, 0.85, 0.4)
const CLOSE_COLOR: Color = Color(1, 0.65, 0.2)
const DANGER_COLOR: Color = Color(1, 0.35, 0.35)
# Time taken by the bars to move to a new value when animate_bars is true
const BAR_ANIMATION_TIME: float = 0.25
# Under this distance from the limit, a score is shown in orange: 10 points of mood, 2 points of school score
const CLOSE_MARGIN: float = 10.0
const SCHOOL_CLOSE_MARGIN: float = 2.0
# Color of the part of a bar that will be lost in a preview
const LOSS_COLOR: Color = Color(0.9, 0.2, 0.2)
const BLINK_DURATION: float = 0.5
# Multipliers go from 0.5 to 2, their bar is filled with this range
const MIN_MULTIPLIER: float = 0.5
const MAX_MULTIPLIER: float = 2.0

# All the small stat bars are blue, and orange when a choice changes them
const STAT_COLOR: Color = Color(0.2, 0.55, 0.95)
const CHANGE_COLOR: Color = Color(1, 0.65, 0.2)
# All the stats shown in the panel
const STAT_TYPES: Array = [StatType.Type.KNOWLEDGE, StatType.Type.METHODOLOGY, StatType.Type.ATTENDANCE, StatType.Type.SOCIAL_LIFE, StatType.Type.LEISURE, StatType.Type.SLEEP]

# Stats used by each score, in the order they are shown
const SCHOOL_STATS: Array = FridayTest.SCHOOL_STATS
const MOOD_STATS: Array = [StatType.Type.SOCIAL_LIFE, StatType.Type.LEISURE, StatType.Type.SLEEP]

# Names of the two scores, used as keys like the stat types
const SCHOOL: String = "school"
const MOOD: String = "mood"

# Bar and value label of each row: key is a StatType.Type or SCHOOL or MOOD
var _bars: Dictionary = {}
var _labels: Dictionary = {}
# White mark at the minimum of each score bar: SCHOOL or MOOD -> ColorRect
var _marks: Dictionary = {}
# Grey minimum written after each score: SCHOOL or MOOD -> Label
var _headers: Dictionary = {}
# Row of the framed columns in the two columns mode, a screen can add its own column in it
var _columns: HBoxContainer = null
# Values shown now: StatType.Type -> float
var _values: Dictionary = {}
# Animations and bars created for a preview, removed when it is cleared
var _preview_tweens: Array[Tween] = []
var _preview_bars: Array[ProgressBar] = []
# Text shown under the scores when a choice makes the player lose
var _warning_label: Label
# Animation of the bars when animate_bars is true, kept so a new one can stop it
var _bars_tween: Tween = null


func _ready() -> void:
	add_theme_constant_override("separation", 18)
	if side_by_side:
		# One column for each score, with its explanation under it
		var columns: HBoxContainer = HBoxContainer.new()
		columns.add_theme_constant_override("separation", 24)
		# The columns take all the height the screen gives to the panel
		columns.size_flags_vertical = Control.SIZE_EXPAND_FILL
		_columns = columns
		# The two columns share the width of the panel in two equal parts
		columns.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		add_child(columns)
		# The title is above the column, so the score row only says it is the current value
		_add_section(_add_column(columns, SCHOOL, "Scolarité", school_icon, school_text), SCHOOL, "Actuel", SCHOOL_STATS)
		_add_section(_add_column(columns, MOOD, "Moral", mood_icon, mood_text), MOOD, "Actuel", MOOD_STATS)
	else:
		# One grid for the two scores, so their bars and values are in the same columns
		var grid: GridContainer = _make_grid()
		add_child(grid)
		_add_section(grid, SCHOOL, "Scolarité", SCHOOL_STATS)
		# Empty row to leave some space between the two scores
		for column in 3:
			var spacer: Control = Control.new()
			spacer.custom_minimum_size.y = section_spacing
			grid.add_child(spacer)
		_add_section(grid, MOOD, "Moral", MOOD_STATS)

	_warning_label = _make_label("", stat_font_size, _danger_color())
	_warning_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_warning_label.custom_minimum_size.x = bar_width + value_width
	_warning_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	# The text takes all the free space under the bars and stays in the middle of it
	_warning_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_warning_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_warning_label.visible = false
	add_child(_warning_label)

	# When the scene is started alone for a test, the player has no stats yet
	if GameManager.stats.is_empty():
		set_values(GameManager.make_start_stats(load("res://data/character/character1.tres")))
	else:
		set_values(GameManager.stats)


# Row of the framed columns, null when the scores are not in columns
func get_columns() -> HBoxContainer:
	return _columns


# Shows the given stats: StatType.Type -> value
func set_values(values: Dictionary) -> void:
	_values = values.duplicate()
	clear_preview()


# Shows what a choice or an item would change, without changing anything
# count is the number of times the modifiers are applied
func show_preview(modifiers: Array[StatModifier], count: int) -> void:
	clear_preview()
	var new_values: Dictionary = _values.duplicate()
	for modifier in modifiers:
		var type: StatType.Type = modifier.get_stat_type()
		if StatType.is_multiplier(type):
			new_values[type] = clampf(new_values[type] + modifier.get_multiplier_bonus() * count, MIN_MULTIPLIER, MAX_MULTIPLIER)
		else:
			new_values[type] = clampf(new_values[type] + modifier.get_flat_bonus() * count, 0.0, 100.0)

	# Each stat that changes shows "before → after" and blinks
	for type in STAT_TYPES:
		_preview_row(type, _values[type], new_values[type])

	# Then the two scores, computed with the new stats
	var school_after: float = FridayTest.get_score(new_values)
	_preview_row(SCHOOL, FridayTest.get_score(_values), school_after)
	_color_score(SCHOOL, school_after, FridayTest.PASS_SCORE, SCHOOL_CLOSE_MARGIN)
	var mood_after: float = GameManager.compute_well_being_score(new_values)
	_preview_row(MOOD, GameManager.compute_well_being_score(_values), mood_after)
	_color_score(MOOD, mood_after, GameManager.DEPRESSION_THRESHOLD, CLOSE_MARGIN)

	# We explain in words when the choice makes the player lose, or puts the next test in danger
	if mood_after < GameManager.DEPRESSION_THRESHOLD:
		_warning_label.text = "Attention : ton moral passerait sous %d, c'est la dépression et la partie s'arrête !" % GameManager.DEPRESSION_THRESHOLD
		_warning_label.visible = true
	elif not FridayTest.is_passing(school_after):
		_warning_label.text = "Attention : ta scolarité passerait sous %d. Si elle y est encore au contrôle du vendredi, la partie s'arrête !" % FridayTest.PASS_SCORE
		_warning_label.visible = true


# Stops the preview and shows the real values again
func clear_preview() -> void:
	for tween in _preview_tweens:
		tween.kill()
	_preview_tweens.clear()
	for preview_bar in _preview_bars:
		preview_bar.queue_free()
	_preview_bars.clear()
	if _warning_label:
		_warning_label.visible = false
	_update_rows()


# Grid of 3 columns: name, bar and value
func _make_grid() -> GridContainer:
	var grid: GridContainer = GridContainer.new()
	grid.columns = 3
	grid.add_theme_constant_override("h_separation", 24)
	grid.add_theme_constant_override("v_separation", row_spacing)
	return grid


# Adds a framed column with a title, a grid for a score and its explanation under it, returns the grid
func _add_column(columns: HBoxContainer, key: String, title: String, icon: Texture2D, text: String) -> GridContainer:
	var box: PanelContainer = PanelContainer.new()
	# The column number is the number of columns already in the row
	var index: int = columns.get_child_count()
	if index < column_styles.size():
		box.add_theme_stylebox_override("panel", column_styles[index])
	else:
		box.add_theme_stylebox_override("panel", make_box_style())
	# The two columns share the width of the panel in two equal parts
	box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	box.custom_minimum_size.x = column_width
	columns.add_child(box)
	var column: VBoxContainer = VBoxContainer.new()
	column.add_theme_constant_override("separation", 22)
	box.add_child(column)

	# Title of the column: the icon and the name of the score, on the same line
	var header: HBoxContainer = HBoxContainer.new()
	header.add_theme_constant_override("separation", 12)
	column.add_child(header)
	header.add_child(_make_icon(icon, 64))
	header.add_child(_make_label(title, score_font_size, _title_color()))

	var grid: GridContainer = _make_grid()
	grid.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	column.add_child(grid)

	# The explanation, with the info icon on its left
	if text != "":
		var text_row: HBoxContainer = HBoxContainer.new()
		# The row takes the free space under the bars, and its text stays in the middle of it
		text_row.size_flags_vertical = Control.SIZE_EXPAND_FILL
		text_row.add_theme_constant_override("separation", 12)
		column.add_child(text_row)
		text_row.add_child(_make_icon(info_icon, 52))
		var label: Label = _make_label(text, stat_font_size, _text_color())
		label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		# Minimum width of 1 so the text wraps instead of making the column wider
		label.custom_minimum_size.x = 1
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		label.add_theme_constant_override("line_spacing", 6)
		# FILL justifies the text: every line takes the whole width, except the last one
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_FILL
		text_row.add_child(label)
	return grid


# Style of a framed box: a light border with round corners, also used by the briefing for the money
static func make_box_style() -> StyleBoxFlat:
	var style: StyleBoxFlat = StyleBoxFlat.new()
	style.bg_color = Color(1, 1, 1, 0.04)
	style.border_color = Color(0.55, 0.65, 0.85, 0.45)
	style.set_border_width_all(2)
	style.set_corner_radius_all(14)
	style.content_margin_left = 28
	style.content_margin_right = 28
	style.content_margin_top = 20
	style.content_margin_bottom = 20
	return style


# Thin line that separates two parts of a framed box, also used by the briefing
static func make_line() -> ColorRect:
	var line: ColorRect = ColorRect.new()
	line.color = Color(0.55, 0.65, 0.85, 0.35)
	line.custom_minimum_size.y = 2
	line.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return line


# Square icon of the given size, the picture keeps its proportions inside
func _make_icon(texture: Texture2D, icon_size: float) -> TextureRect:
	var icon: TextureRect = TextureRect.new()
	icon.texture = texture
	icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	icon.custom_minimum_size = Vector2(icon_size, icon_size)
	icon.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	return icon


# Adds a score with its big bar, then one smaller row for each stat used to compute it
func _add_section(grid: GridContainer, key: String, title: String, types: Array) -> void:
	# The score row: bigger text and a thicker bar with a mark at the minimum
	grid.add_child(_make_label(title, score_font_size, _title_color()))
	var score_bar: ProgressBar = _make_bar(score_bar_height, _safe_color())
	# The school score goes from 0 to 20, the mood from 0 to 100
	if key == SCHOOL:
		score_bar.max_value = FridayTest.MAX_SCORE
		score_bar.step = 0.1
	grid.add_child(score_bar)
	_add_limit_mark(score_bar, key)
	var score_label: Label = _make_label("", score_font_size, _safe_color())
	score_label.custom_minimum_size.x = value_width
	# The minimum is written in grey after the value: "80 / 50"
	var value_box: HBoxContainer = HBoxContainer.new()
	value_box.add_theme_constant_override("separation", 0)
	grid.add_child(value_box)
	score_label.custom_minimum_size.x = 0
	value_box.add_child(score_label)
	# Its text is written in _update_rows, because the minimum can change each year
	var minimum_label: Label = _make_label("", score_font_size, _minimum_color())
	value_box.add_child(minimum_label)
	_headers[key] = minimum_label
	# The value width is kept for the whole "80 / 50", so nothing moves during a preview
	value_box.custom_minimum_size.x = value_width
	_bars[key] = score_bar
	_labels[key] = score_label

	# The rows of the stats, moved a bit to the right to show they are inside the score
	for type in types:
		var name_margin: MarginContainer = MarginContainer.new()
		name_margin.add_theme_constant_override("margin_left", stat_indent)
		name_margin.add_child(_make_label(StatType.display_name(type), stat_font_size, _text_color()))
		grid.add_child(name_margin)

		var bar: ProgressBar = _make_bar(stat_bar_height, STAT_COLOR)
		# The stat bar can be smaller than the score bar, it is then moved to the right like the stat names
		bar.custom_minimum_size.x = bar_width * stat_bar_ratio
		bar.size_flags_horizontal = Control.SIZE_SHRINK_END
		if StatType.is_multiplier(type):
			bar.min_value = MIN_MULTIPLIER
			bar.max_value = MAX_MULTIPLIER
			bar.step = 0.01
		grid.add_child(bar)
		var label: Label = _make_label("", stat_font_size, _value_color(STAT_COLOR))
		grid.add_child(label)
		_bars[type] = bar
		_labels[type] = label


# Small white line on a score bar that shows the minimum to reach
func _add_limit_mark(bar: ProgressBar, key: String) -> void:
	var mark: ColorRect = ColorRect.new()
	mark.color = Color(1, 1, 1, 0.9)
	mark.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bar.add_child(mark)
	# The mark goes a bit over and under the bar, its place is set in _place_limit_mark
	mark.anchor_top = 0.0
	mark.anchor_bottom = 1.0
	mark.offset_left = -2.0
	mark.offset_right = 2.0
	mark.offset_top = -4.0
	mark.offset_bottom = 4.0
	_marks[key] = mark


# Moves the mark of a score to its limit: 10 on a bar from 0 to 20, 20 on a bar from 0 to 100
func _place_limit_mark(key: String, limit: float) -> void:
	var ratio: float = limit / _bars[key].max_value
	_marks[key].anchor_left = ratio
	_marks[key].anchor_right = ratio


# Writes the real value of each row in its bar and label
func _update_rows() -> void:
	if _values.is_empty():
		return
	# When the bars are animated, all of them move at the same time and slow down at the end
	if _bars_tween != null:
		_bars_tween.kill()
	if animate_bars:
		_bars_tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	for type in STAT_TYPES:
		_set_bar(_bars[type], _values[type])
		_labels[type].text = _format(type, _values[type])
		_labels[type].modulate.a = 1.0
		# The stat is not changed by a choice, so its bar and its value are blue
		_color_stat(type, STAT_COLOR)
	var mood: float = GameManager.compute_well_being_score(_values)
	_set_bar(_bars[MOOD], mood)
	# The minimum of the mood is written in grey after the value: "80 / 20"
	_headers[MOOD].text = " / %d" % GameManager.DEPRESSION_THRESHOLD
	_labels[MOOD].text = "%d" % mood
	_labels[MOOD].modulate.a = 1.0
	_color_score(MOOD, mood, GameManager.DEPRESSION_THRESHOLD, CLOSE_MARGIN)
	_update_school_row()
	_place_limit_mark(MOOD, GameManager.DEPRESSION_THRESHOLD)


# Writes the school score computed from the stats: "12,5 / 10"
# The white mark is at 10, the minimum to pass the Friday test
func _update_school_row() -> void:
	var score: float = FridayTest.get_score(_values)
	_set_bar(_bars[SCHOOL], score)
	# The minimum of the school score is written in grey after the value, like the mood
	_headers[SCHOOL].text = " / %d" % FridayTest.PASS_SCORE
	_labels[SCHOOL].text = FridayTest.format_score(score)
	_labels[SCHOOL].modulate.a = 1.0
	_color_score(SCHOOL, score, FridayTest.PASS_SCORE, SCHOOL_CLOSE_MARGIN)
	_place_limit_mark(SCHOOL, FridayTest.PASS_SCORE)


# Puts a value in a bar, with a smooth move when animate_bars is true
func _set_bar(bar: ProgressBar, value: float) -> void:
	if animate_bars:
		_bars_tween.tween_property(bar, "value", value, BAR_ANIMATION_TIME)
	else:
		bar.value = value


# Shows "before → after" on a row that changes, with a blinking bar for the difference
func _preview_row(key: Variant, current: float, target: float) -> void:
	# Values are rounded like they are written, so a tiny change is not shown
	if _format(key, current) == _format(key, target):
		return
	_labels[key].text = "%s → %s" % [_format(key, current), _format(key, target)]

	var bar: ProgressBar = _bars[key]
	bar.value = min(current, target)
	# A small stat bar changed by the choice becomes orange, the score bars keep their own colors
	if key is int:
		_color_stat(key, CHANGE_COLOR)
	# A second bar drawn behind the real one shows the bigger value, so only the difference sticks out
	var preview_bar: ProgressBar = ProgressBar.new()
	preview_bar.min_value = bar.min_value
	preview_bar.max_value = bar.max_value
	preview_bar.step = bar.step
	preview_bar.value = max(current, target)
	preview_bar.show_percentage = false
	preview_bar.show_behind_parent = true
	preview_bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	preview_bar.add_theme_stylebox_override("background", StyleBoxEmpty.new())
	var fill: StyleBoxFlat = bar.get_theme_stylebox("fill").duplicate()
	# On a score bar, the part that will be lost is red
	if key is String and target < current:
		fill.bg_color = LOSS_COLOR
	preview_bar.add_theme_stylebox_override("fill", fill)
	bar.add_child(preview_bar)
	preview_bar.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_preview_bars.append(preview_bar)

	# The difference and the label blink: their opacity goes from 1 to 0.2 then back to 1, in a loop
	var tween: Tween = create_tween().set_loops()
	tween.tween_property(preview_bar, "modulate:a", 0.2, BLINK_DURATION)
	tween.parallel().tween_property(_labels[key], "modulate:a", 0.2, BLINK_DURATION)
	tween.tween_property(preview_bar, "modulate:a", 1.0, BLINK_DURATION)
	tween.parallel().tween_property(_labels[key], "modulate:a", 1.0, BLINK_DURATION)
	_preview_tweens.append(tween)


# Gives a color to the bar and the value of a small stat
func _color_stat(type: StatType.Type, color: Color) -> void:
	var fill: StyleBoxFlat = _bars[type].get_theme_stylebox("fill") as StyleBoxFlat
	fill.bg_color = color
	_labels[type].add_theme_color_override("font_color", _value_color(color))


# Puts a score in green, orange or red depending on how far it is from its limit
func _color_score(key: String, score: float, limit: float, close_margin: float) -> void:
	var color: Color = _safe_color()
	if score < limit:
		color = _danger_color()
	elif score < limit + close_margin:
		color = _close_color()
	_labels[key].add_theme_color_override("font_color", color)
	var fill: StyleBoxFlat = _bars[key].get_theme_stylebox("fill") as StyleBoxFlat
	fill.bg_color = color


# Writes a value: "x1,30" for a multiplier, "57" for the other stats and the scores
func _format(key: Variant, value: float) -> String:
	if key is int and StatType.is_multiplier(key):
		return ("x%.2f" % value).replace(".", ",")
	# The school score is out of 20, so it keeps one decimal: "12,5"
	if key is String and key == SCHOOL:
		return FridayTest.format_score(value)
	return "%d" % value


# Creates a label with its own style, so the theme of the screen does not add margins
func _make_label(text: String, font_size: int, color: Color) -> Label:
	var label: Label = Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	label.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	return label


# Creates a rounded bar with the given height and fill color
func _make_bar(height: float, color: Color) -> ProgressBar:
	var bar: ProgressBar = ProgressBar.new()
	bar.custom_minimum_size = Vector2(bar_width, height)
	bar.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	bar.show_percentage = false
	bar.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var background: StyleBoxFlat = StyleBoxFlat.new()
	background.bg_color = Color(1, 1, 1, 0.15)
	background.set_corner_radius_all(10)
	var fill: StyleBoxFlat = StyleBoxFlat.new()
	fill.bg_color = color
	fill.set_corner_radius_all(10)
	bar.add_theme_stylebox_override("background", background)
	bar.add_theme_stylebox_override("fill", fill)
	return bar


# Color of the titles and of the values
func _title_color() -> Color:
	return Color.WHITE


# Color of the stat names and of the explanations
func _text_color() -> Color:
	return Color(0.78, 0.83, 0.93)


# Color of the minimum written after a score
func _minimum_color() -> Color:
	return Color(0.55, 0.62, 0.75)


# Color of the value of a stat
func _value_color(color: Color) -> Color:
	return color


# Colors of a score: safe, close to the minimum, or under it
func _safe_color() -> Color:
	return _value_color(SAFE_COLOR)


func _close_color() -> Color:
	return _value_color(CLOSE_COLOR)


func _danger_color() -> Color:
	return _value_color(DANGER_COLOR)
