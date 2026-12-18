# Screen where the player chooses the game mode: one semester or a whole year (two semesters)
extends Control

# Paths of the previous and next screens
const MAIN_MENU_PATH: String = "res://ui/main/main_menu.tscn"
const CHARACTER_SELECT_PATH: String = "res://ui/character/character_select.tscn"

# The two mode buttons, then the back and confirm buttons
@onready var _semester_button: Button = %SemesterButton
@onready var _year_button: Button = %YearButton
@onready var _back_button: Button = %BackButton
@onready var _confirm_button: Button = %ConfirmButton


# Called when the scene is loaded
func _ready() -> void:
	# We put the two mode buttons in a group so only one can be pressed at a time
	var group: ButtonGroup = ButtonGroup.new()
	_semester_button.button_group = group
	_year_button.button_group = group

	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)

	# When the mouse goes on a button it gets highlighted, and when it leaves it is not anymore
	_back_button.mouse_entered.connect(_back_button.grab_focus)
	_back_button.mouse_exited.connect(_back_button.release_focus)
	_confirm_button.mouse_entered.connect(_confirm_button.grab_focus)
	_confirm_button.mouse_exited.connect(_confirm_button.release_focus)

	# When a button is pressed, we call its function written below
	_semester_button.pressed.connect(_on_semester_pressed)
	_year_button.pressed.connect(_on_year_pressed)
	_back_button.pressed.connect(_on_back_pressed)
	_confirm_button.pressed.connect(_on_confirm_pressed)

	# We show the mode that was already chosen before
	_select_mode(GameManager.selected_mode)


# Saves the chosen mode in GameManager and presses the right button
func _select_mode(mode: GameManager.GameMode) -> void:
	GameManager.selected_mode = mode

	# We press the button of this mode and the group releases the other one
	if mode == GameManager.GameMode.SEMESTER:
		_semester_button.button_pressed = true
	else:
		_year_button.button_pressed = true


# Chooses the semester mode
func _on_semester_pressed() -> void:
	AudioManager.play_click()
	_select_mode(GameManager.GameMode.SEMESTER)


# Chooses the year mode
func _on_year_pressed() -> void:
	AudioManager.play_click()
	_select_mode(GameManager.GameMode.YEAR)


# Goes back to the main menu
func _on_back_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(MAIN_MENU_PATH)


# Goes to the character select screen
func _on_confirm_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(CHARACTER_SELECT_PATH)
