# Blue button with a school icon that opens a window with the school results, the mood and all the stats
# It is put on the game screens, so the player can always check the two scores
extends Button
class_name ScoresButton

# Window opened by the button, null when it is closed
var _window: CanvasLayer = null


func _ready() -> void:
	# When the mouse goes on the button it gets highlighted, and when it leaves it is not anymore
	mouse_entered.connect(grab_focus)
	mouse_exited.connect(release_focus)
	# When the button is pressed, the window opens
	pressed.connect(_on_pressed)


# Escape closes the window
func _unhandled_input(event: InputEvent) -> void:
	if _window != null and event.is_action_pressed("ui_cancel"):
		get_viewport().set_input_as_handled()
		_close_window()


func _on_pressed() -> void:
	AudioManager.play_click()
	open_window()


# Builds the window: a dark background over the screen, and a panel with the scores in the middle
func open_window() -> void:
	if _window != null:
		return
	release_focus()
	# A CanvasLayer is drawn over everything else of the screen
	_window = CanvasLayer.new()
	_window.layer = 10
	add_child(_window)

	var background: ColorRect = ColorRect.new()
	background.color = Color(0, 0, 0, 0.6)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_window.add_child(background)
	# A click on the dark background closes the window
	background.gui_input.connect(_on_background_input)

	var center: CenterContainer = CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_window.add_child(center)

	var panel: PanelContainer = PanelContainer.new()
	var panel_style: StyleBoxFlat = StyleBoxFlat.new()
	panel_style.bg_color = Color(0.05, 0.08, 0.18, 1)
	panel_style.border_color = Color(1, 1, 1, 0.25)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(10)
	panel_style.set_content_margin_all(64)
	panel.add_theme_stylebox_override("panel", panel_style)
	center.add_child(panel)

	var box: VBoxContainer = VBoxContainer.new()
	box.add_theme_constant_override("separation", 44)
	panel.add_child(box)

	var title: Label = Label.new()
	title.text = "Mes résultats"
	title.add_theme_font_size_override("font_size", 40)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(title)

	var scores_panel: ScoresPanel = ScoresPanel.new()
	scores_panel.score_font_size = 32
	scores_panel.stat_font_size = 26
	scores_panel.bar_width = 340.0
	scores_panel.value_width = 160.0
	scores_panel.score_bar_height = 34.0
	scores_panel.stat_bar_height = 22.0
	scores_panel.row_spacing = 20
	# The stats are moved to the right and their bars are a bit smaller, like on the character screen
	scores_panel.stat_indent = 64
	scores_panel.stat_bar_ratio = 0.85
	box.add_child(scores_panel)
	scores_panel.set_values(GameManager.stats)

	# The close button looks like this button
	var close_button: Button = Button.new()
	close_button.text = "Fermer"
	close_button.custom_minimum_size = custom_minimum_size
	close_button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	close_button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	for style_name in ["normal", "hover", "pressed", "hover_pressed", "focus"]:
		close_button.add_theme_stylebox_override(style_name, get_theme_stylebox(style_name))
	for color_name in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color", "font_hover_pressed_color"]:
		close_button.add_theme_color_override(color_name, get_theme_color(color_name))
	close_button.add_theme_font_size_override("font_size", get_theme_font_size("font_size"))
	box.add_child(close_button)
	# When the mouse goes on the close button it gets highlighted, and when it leaves it is not anymore
	close_button.mouse_entered.connect(close_button.grab_focus)
	close_button.mouse_exited.connect(close_button.release_focus)
	# When the close button is pressed, the window closes
	close_button.pressed.connect(_on_close_pressed)


func _close_window() -> void:
	if _window != null:
		_window.queue_free()
		_window = null


func _on_close_pressed() -> void:
	AudioManager.play_click()
	_close_window()


# Closes the window when the player clicks outside the panel
func _on_background_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_close_window()
