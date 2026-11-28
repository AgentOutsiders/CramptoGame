# Paper frieze with the days of the week, used on the event and week-end screens
extends PanelContainer
class_name WeekFrieze

# Short names of the days shown in the frieze
const DAY_NAMES: Array[String] = ["Lun", "Mar", "Mer", "Jeu", "Ven", "Sam", "Dim"]
# Colors of the days: dark for the days with an event, pale for the others
const DAY_COLOR: Color = Color(0.11, 0.14, 0.3)
const OTHER_DAY_COLOR: Color = Color(0.11, 0.14, 0.3, 0.35)

@onready var days_container: HBoxContainer = %DaysHBoxContainer


# Creates the days of the week
# The days in highlighted_days get a highlighter stroke, the event days have a dot under them
func show_week(highlighted_days: Array[int]) -> void:
	for day in range(DAY_NAMES.size()):
		var day_box: VBoxContainer = VBoxContainer.new()
		day_box.custom_minimum_size = Vector2(108, 0)
		day_box.add_theme_constant_override("separation", -18)
		day_box.alignment = BoxContainer.ALIGNMENT_CENTER
		days_container.add_child(day_box)

		# Name of the day
		var day_label: Label = Label.new()
		day_label.text = DAY_NAMES[day]
		day_label.custom_minimum_size = Vector2(0, 44)
		day_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		day_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		day_label.add_theme_font_size_override("font_size", 28)
		day_box.add_child(day_label)

		# Dot under the days that have an event
		var dot_label: Label = Label.new()
		dot_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		dot_label.add_theme_font_size_override("font_size", 40)
		dot_label.add_theme_color_override("font_color", DAY_COLOR)
		day_box.add_child(dot_label)
		if day in GameManager.event_days:
			dot_label.text = "•"

		if day in highlighted_days:
			# The day shown now gets a highlighter stroke behind it
			var stroke: StyleBoxTexture = StyleBoxTexture.new()
			stroke.texture = Highlighter.get_image("day_highlight.png")
			day_label.add_theme_stylebox_override("normal", stroke)
			day_label.add_theme_color_override("font_color", DAY_COLOR)
		elif day in GameManager.event_days:
			day_label.add_theme_color_override("font_color", DAY_COLOR)
		else:
			day_label.add_theme_color_override("font_color", OTHER_DAY_COLOR)
