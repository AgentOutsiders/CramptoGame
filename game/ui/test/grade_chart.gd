# Curve of the Friday test scores, drawn like a pen line on the report paper
# One point for each week of the semester, the weeks to come are only small empty circles
# When the mouse is over a point, a small bubble shows the week and its score
class_name GradeChart
extends Control

const INK_COLOR: Color = Color(0.11, 0.14, 0.3)
const SOFT_INK_COLOR: Color = Color(0.35, 0.4, 0.55, 0.55)
const LOSS_COLOR: Color = Color(0.75, 0.2, 0.2)
const PAPER_COLOR: Color = Color(0.98, 0.96, 0.9)
const FONT_SIZE: int = 16
const BUBBLE_FONT_SIZE: int = 18
# Scores written on the left of the chart
const SCALE_SCORES: Array[float] = [5.0, 10.0, 15.0, 20.0]
# Space on the left for the scores, and at the bottom for the week numbers
const LEFT_MARGIN: float = 44.0
const BOTTOM_MARGIN: float = 26.0
const TOP_MARGIN: float = 14.0
const RIGHT_MARGIN: float = 14.0
const POINT_RADIUS: float = 6.0
const LINE_WIDTH: float = 3.0
# Distance to a point where the mouse is over it, in pixels
const HOVER_DISTANCE: float = 16.0
# Time to draw the line to the new score, in seconds
const DRAW_TIME: float = 0.6

var _scores: Array[float] = []
var _week_count: int = 16
# Part of the last segment that is drawn, from 0 to 1, it grows when a new score comes
var _last_progress: float = 1.0
# True when the last point is the score of this week: it gets a highlighter circle
var _has_new_score: bool = false
# Index of the point under the mouse, -1 when there is none
var _hovered_index: int = -1


func _ready() -> void:
	# When the mouse leaves the chart, the bubble of the score is hidden
	mouse_exited.connect(_set_hovered_index.bind(-1))


# Shows the scores, and draws the line to the last one when it is new
func show_scores(new_scores: Array[float], total_weeks: int, is_new: bool) -> void:
	_scores = new_scores.duplicate()
	_week_count = maxi(total_weeks, _scores.size())
	_has_new_score = is_new
	_last_progress = 0.0 if is_new else 1.0
	queue_redraw()
	if is_new:
		var tween: Tween = create_tween()
		tween.tween_method(_set_last_progress, 0.0, 1.0, DRAW_TIME).set_ease(Tween.EASE_OUT)


func _set_last_progress(value: float) -> void:
	_last_progress = value
	queue_redraw()


func _set_hovered_index(index: int) -> void:
	if index != _hovered_index:
		_hovered_index = index
		queue_redraw()


# Finds the point under the mouse when it moves on the chart
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var found: int = -1
		for index in range(_scores.size()):
			if event.position.distance_to(_get_point(index, _scores[index])) <= HOVER_DISTANCE:
				found = index
		_set_hovered_index(found)


# Position on the chart of the score of a week, the first week is 0
func _get_point(week_index: int, value: float) -> Vector2:
	var width: float = size.x - LEFT_MARGIN - RIGHT_MARGIN
	var height: float = size.y - TOP_MARGIN - BOTTOM_MARGIN
	var x: float = LEFT_MARGIN + width * week_index / maxf(_week_count - 1, 1)
	var y: float = TOP_MARGIN + height * (1.0 - value / FridayTest.MAX_SCORE)
	return Vector2(x, y)


func _draw() -> void:
	var font: Font = get_theme_default_font()
	_draw_scale(font)
	_draw_weeks(font)
	_draw_curve()
	_draw_bubble(font)


# Scores on the left, with a light line for each one, and the bottom line of the chart
func _draw_scale(font: Font) -> void:
	for value in SCALE_SCORES:
		var y: float = _get_point(0, value).y
		var text: String = str(int(value))
		var text_width: float = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE).x
		draw_string(font, Vector2(LEFT_MARGIN - 10 - text_width, y + FONT_SIZE * 0.35), text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE, SOFT_INK_COLOR)
		draw_dashed_line(Vector2(LEFT_MARGIN, y), Vector2(size.x - RIGHT_MARGIN, y), Color(SOFT_INK_COLOR, 0.25), 1.0, 4.0)
	var bottom_y: float = _get_point(0, 0.0).y
	draw_line(Vector2(LEFT_MARGIN, bottom_y), Vector2(size.x - RIGHT_MARGIN, bottom_y), SOFT_INK_COLOR, 1.5)


# Number of each week under the chart, darker for the weeks already done
func _draw_weeks(font: Font) -> void:
	for index in range(_week_count):
		var x: float = _get_point(index, 0.0).x
		var text: String = str(index + 1)
		var text_width: float = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE).x
		var color: Color = INK_COLOR if index < _scores.size() else SOFT_INK_COLOR
		draw_string(font, Vector2(x - text_width / 2, size.y - 4), text, HORIZONTAL_ALIGNMENT_LEFT, -1, FONT_SIZE, color)
		# The weeks to come are small empty circles on the bottom line
		if index >= _scores.size():
			draw_arc(_get_point(index, 0.0), 3.0, 0, TAU, 12, SOFT_INK_COLOR, 1.5, true)


# Pen line between the scores, then a point on each score: red under the minimum
func _draw_curve() -> void:
	var last_index: int = _scores.size() - 1
	for index in range(1, _scores.size()):
		var start: Vector2 = _get_point(index - 1, _scores[index - 1])
		var end: Vector2 = _get_point(index, _scores[index])
		if index == last_index:
			end = start.lerp(end, _last_progress)
		draw_line(start, end, INK_COLOR, LINE_WIDTH, true)
	for index in range(_scores.size()):
		# The new point appears when the line reaches it
		if index == last_index and _last_progress < 1.0:
			continue
		var point: Vector2 = _get_point(index, _scores[index])
		if index == _hovered_index or (index == last_index and _has_new_score):
			draw_circle(point, POINT_RADIUS * 2.4, Color(Highlighter.get_color(), 0.6))
		var color: Color = INK_COLOR if FridayTest.is_passing(_scores[index]) else LOSS_COLOR
		draw_circle(point, POINT_RADIUS, color)


# Small paper bubble above the point under the mouse, with the week and the score
func _draw_bubble(font: Font) -> void:
	if _hovered_index < 0 or _hovered_index >= _scores.size():
		return
	var value: float = _scores[_hovered_index]
	var text: String = "Semaine %d : %s/20" % [_hovered_index + 1, FridayTest.format_score(value)]
	var text_size: Vector2 = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, BUBBLE_FONT_SIZE)
	var box_size: Vector2 = text_size + Vector2(20, 12)
	var point: Vector2 = _get_point(_hovered_index, value)
	# The bubble goes above the point, or under it when there is no space, and stays inside the chart
	var box_y: float = point.y - POINT_RADIUS * 3 - box_size.y
	if box_y < 0:
		box_y = point.y + POINT_RADIUS * 3
	var box_x: float = clampf(point.x - box_size.x / 2, 0, size.x - box_size.x)
	var box: Rect2 = Rect2(Vector2(box_x, box_y), box_size)
	draw_rect(box, PAPER_COLOR)
	draw_rect(box, INK_COLOR, false, 2.0)
	var color: Color = INK_COLOR if FridayTest.is_passing(value) else LOSS_COLOR
	var baseline: float = box.position.y + (box_size.y + font.get_ascent(BUBBLE_FONT_SIZE) - font.get_descent(BUBBLE_FONT_SIZE)) / 2
	draw_string(font, Vector2(box.position.x + 10, baseline), text, HORIZONTAL_ALIGNMENT_LEFT, -1, BUBBLE_FONT_SIZE, color)
