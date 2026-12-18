# Terms of use screen: the license of the game and a link to its full text
extends Control

# Path of the previous screen
const SETTINGS_PATH: String = "res://ui/settings/settings.tscn"

# Link to the full text of the license and back button
@onready var _license_link: LinkButton = %LicenseLink
@onready var _back_button: Button = %BackButton


# Called when the scene is loaded
func _ready() -> void:
	# When the link is pressed, we play a click (the LinkButton opens the web page by itself)
	_license_link.pressed.connect(AudioManager.play_click)

	# When the back button is pressed, we call _on_back_pressed
	_back_button.pressed.connect(_on_back_pressed)

	# When the mouse goes on the button it gets highlighted, and when it leaves it is not anymore
	_back_button.mouse_entered.connect(_back_button.grab_focus)
	_back_button.mouse_exited.connect(_back_button.release_focus)

	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)


# Goes back to the settings screen
func _on_back_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(SETTINGS_PATH)
