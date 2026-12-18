# Paper frieze with the days of the week, used on the day, test and week-end screens
extends PanelContainer
class_name WeekFrieze

# Short names of the days shown in the frieze
const DAY_NAMES: Array[String] = ["Lun", "Mar", "Mer", "Jeu", "Ven", "Sam", "Dim"]
# Colors of the days: dark for the current and finished days, pale for the days to come
const DAY_COLOR: Color = Color(0.11, 0.14, 0.3)
const OTHER_DAY_COLOR: Color = Color(0.11, 0.14, 0.3, 0.35)
# Time for the highlighter stroke of the current day to be drawn
const STROKE_TIME: float = 0.3

@onready var _days_container: HBoxContainer = %DaysHBoxContainer


# Creates the days of the week
# The days in highlighted_days get a highlighter stroke, and the moment of the day is written under them
# The days before finished_day_count are finished, they have a dot under them
func show_week(highlighted_days: Array[int], finished_day_count: int = 0, moment_text: String = "") -> void:
	# The frieze can be drawn again during the week, so we remove the old days
	for child in _days_container.get_children():
		child.queue_free()

	for day in range(DAY_NAMES.size()):
		var day_box: VBoxContainer = VBoxContainer.new()
		day_box.custom_minimum_size = Vector2(108, 0)
		day_box.add_theme_constant_override("separation", -18)
		day_box.alignment = BoxContainer.ALIGNMENT_CENTER
		_days_container.add_child(day_box)

		# Name of the day
		var day_label: Label = Label.new()
		day_label.text = DAY_NAMES[day]
		day_label.custom_minimum_size = Vector2(0, 44)
		day_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		day_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		day_label.add_theme_font_size_override("font_size", 28)
		day_box.add_child(day_label)

		# Under the day: a dot when it is finished, the moment of the day when it is the current one
		var under_label: Label = Label.new()
		under_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		under_label.add_theme_font_size_override("font_size", 40)
		under_label.add_theme_color_override("font_color", DAY_COLOR)
		day_box.add_child(under_label)

		if day in highlighted_days:
			# The day shown now gets a highlighter stroke behind it
			var stroke: StyleBoxTexture = StyleBoxTexture.new()
			stroke.texture = Highlighter.get_image("day_highlight.png")
			day_label.add_theme_stylebox_override("normal", stroke)
			day_label.add_theme_color_override("font_color", DAY_COLOR)
			if moment_text != "":
				under_label.text = moment_text
				under_label.add_theme_font_size_override("font_size", 16)
				under_label.custom_minimum_size = Vector2(0, 40)
				under_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
			_play_stroke(day_label)
		elif day < finished_day_count:
			day_label.add_theme_color_override("font_color", DAY_COLOR)
			under_label.text = "•"
		else:
			day_label.add_theme_color_override("font_color", OTHER_DAY_COLOR)


# The current day pops a little, like a highlighter stroke that is just drawn
func _play_stroke(day_label: Label) -> void:
	await get_tree().process_frame
	day_label.pivot_offset = day_label.size / 2
	day_label.scale = Vector2(0.6, 1.0)
	var tween: Tween = create_tween()
	tween.tween_property(day_label, "scale", Vector2.ONE, STROKE_TIME).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
