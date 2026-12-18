# Credits screen with the names scrolling from bottom to top
extends Control

# Path of the previous screen and font used for the texts
const SETTINGS_PATH: String = "res://ui/settings/settings.tscn"
const FONT: Font = preload("res://assets/font/PixelOperator8.ttf")

# Dark blue color of the text, like a pen
const INK: Color = Color(0.11, 0.14, 0.3)

# Speed of the scrolling in pixels per second
const SCROLL_SPEED: float = 40.0

# Time in seconds before the scrolling starts
const START_PAUSE: float = 1.5

# Content of the credits: a title and its lines for each section
const SECTIONS: Array = [
	{"title": "Équipe", "lines": ["Alexis Danrée", "Yanis Herlin", "Maxime Peignier", "Lucas Treiber-Lustig"]},
	{"title": "Projet", "lines": ["Projet T3 - BUT Informatique", "IUT Robert Schuman"]},
	{"title": "Licence du jeu", "lines": ["PolyForm Noncommercial 1.0.0"]},
	{"title": "Police d'écriture", "lines": ["Pixel Operator 8", "par Jayvee Enaguas", "licence CC0 1.0"]},
	{"title": "Moteur de jeu", "lines": ["Godot Engine", "licence MIT"]},
	{"title": "Effets sonores", "lines": ["\"Button Press\"", "par DRAGON-STUDIO", "\"Cashier ka-ching sound effect\"", "par u_byub5wd934", "via Pixabay, Pixabay Content License"]},
	{"title": "Images", "lines": ["Dessinées par l'équipe,", "créées avec des scripts Python", "écrits avec Claude Code,", "ou générées par IA (Gemini)", "puis pixélisées"]},
	{"title": "Dinosaures", "lines": ["(photo de profil du projet)", "par Arks, @ArksDigital", "arks.itch.io/dino-characters", "licence CC BY 4.0"]},
]

# Font size of the license texts at the end of the credits, small so the long lines fit on the paper
const LICENSE_FONT_SIZE: int = 14

# Notice asked by the FreeType license, FreeType is used by Godot to draw the texts
const FREETYPE_NOTICE: Array[String] = [
	"Portions of this software are copyright © 2025 The FreeType Project",
	"(www.freetype.org). All rights reserved.",
]

# Area that hides what goes out, list of the names and back button
@onready var _scroller: Control = %Scroller
@onready var _credits_list: VBoxContainer = %CreditsList
@onready var _back_button: Button = %BackButton

# Time left before the scrolling starts
var _wait_time: float = START_PAUSE


# Called when the scene is loaded
func _ready() -> void:
	_build_credits()

	# When the back button is pressed, we call _on_back_pressed
	_back_button.pressed.connect(_on_back_pressed)

	# When the mouse goes on the button it gets highlighted, and when it leaves it is not anymore
	_back_button.mouse_entered.connect(_back_button.grab_focus)
	_back_button.mouse_exited.connect(_back_button.release_focus)

	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)


# Called every frame, delta is the time since the last frame
func _process(delta: float) -> void:
	# We wait a little before starting to scroll
	if _wait_time > 0:
		_wait_time = _wait_time - delta
		return

	# We move the list up
	_credits_list.position.y = _credits_list.position.y - SCROLL_SPEED * delta

	# When the list is completely out at the top, we put it back at the bottom
	if _credits_list.position.y < -_credits_list.size.y:
		_credits_list.position.y = _scroller.size.y


# Creates the labels of the credits from the SECTIONS list
func _build_credits() -> void:
	var title_box: StyleBoxTexture = _create_title_box()

	for section in SECTIONS:
		# The title of the section with a highlighter stroke behind it
		var title: Label = _create_label(section["title"], 36)
		title.add_theme_stylebox_override("normal", title_box)
		_credits_list.add_child(title)

		# The lines of the section
		for line in section["lines"]:
			var line_label: Label = _create_label(line, 28)
			_credits_list.add_child(line_label)

		# An empty space between two sections
		var spacer: Control = Control.new()
		spacer.custom_minimum_size.y = 30
		_credits_list.add_child(spacer)

	# The MIT license of Godot asks to give its text with the game, we take it from the engine so it is exact
	var license_title: Label = _create_label("Licence de Godot Engine", 36)
	license_title.add_theme_stylebox_override("normal", title_box)
	_credits_list.add_child(license_title)
	for line in Engine.get_license_text().split("\n"):
		_credits_list.add_child(_create_label(line, LICENSE_FONT_SIZE))

	var spacer_end: Control = Control.new()
	spacer_end.custom_minimum_size.y = 30
	_credits_list.add_child(spacer_end)
	for line in FREETYPE_NOTICE:
		_credits_list.add_child(_create_label(line, LICENSE_FONT_SIZE))

	# The last line of the credits
	var spacer_thanks: Control = Control.new()
	spacer_thanks.custom_minimum_size.y = 30
	_credits_list.add_child(spacer_thanks)
	var thanks: Label = _create_label("Merci d'avoir joué !", 36)
	thanks.add_theme_stylebox_override("normal", title_box)
	_credits_list.add_child(thanks)


# Creates the highlighter stroke shown behind the titles
func _create_title_box() -> StyleBoxTexture:
	var box: StyleBoxTexture = StyleBoxTexture.new()
	box.texture = Highlighter.get_image("credits_highlight.png")

	# The margins keep the ends of the stroke from being stretched
	box.texture_margin_left = 48
	box.texture_margin_right = 64

	# Space between the stroke and the text
	box.content_margin_left = 72
	box.content_margin_right = 80
	box.content_margin_top = 20
	box.content_margin_bottom = 27
	return box


# Creates a centered label with our font and ink color
func _create_label(text: String, font_size: int) -> Label:
	var label: Label = Label.new()
	label.text = text

	# The label stays in the middle and only takes the size of its text
	label.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER

	# We change the font, the size and the color of the text
	label.add_theme_font_override("font", FONT)
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", INK)
	return label


# Goes back to the settings screen
func _on_back_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(SETTINGS_PATH)
