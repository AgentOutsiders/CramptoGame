# Screen shown after the character select: it explains how to win with the scores of the chosen character
extends Control

const CHARACTER_SELECT_PATH: String = "res://ui/character/character_select.tscn"

@onready var scores_panel: ScoresPanel = %ScoresPanel
@onready var money_panel: PanelContainer = %MoneyPanel
@onready var rent_label: Label = %RentLabel
@onready var back_button: Button = %BackButton
@onready var start_button: Button = %StartButton


func _ready() -> void:
	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)

	# When the mouse goes on a button it gets highlighted, and when it leaves it is not anymore
	back_button.mouse_entered.connect(back_button.grab_focus)
	back_button.mouse_exited.connect(back_button.release_focus)
	start_button.mouse_entered.connect(start_button.grab_focus)
	start_button.mouse_exited.connect(start_button.release_focus)

	# When a button is pressed, we call its function written below
	back_button.pressed.connect(_on_back_pressed)
	start_button.pressed.connect(_on_start_pressed)

	# The money box becomes the third column, next to the school results and the mood
	money_panel.reparent(scores_panel.get_columns())

	var character: CharacterData = GameManager.selected_character
	if character == null:
		# The scene was started alone for a test, we take the first character
		character = load("res://data/character/character1.tres")
		GameManager.selected_character = character
	show_character(character)


# Shows the two scores of the chosen character at the start of the game
func show_character(character: CharacterData) -> void:
	# The game is not started yet, so the minimum to pass is the one of the first year
	GameManager.current_school_threshold = GameManager.SCHOOL_PASS_THRESHOLD
	# We show the two scores of the character with the stats used to compute them
	scores_panel.set_values(GameManager.make_start_stats(character))

	rent_label.text = "Loyer : %d € toutes les %d semaines. Si tu ne peux pas payer, la partie s'arrête." % [GameManager.RENT_AMOUNT, GameManager.RENT_FREQUENCY_WEEKS]


# Goes back to the character select
func _on_back_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(CHARACTER_SELECT_PATH)


# Starts the game with the chosen character
func _on_start_pressed() -> void:
	AudioManager.play_click()
	GameManager.start_new_run(GameManager.selected_character, GameManager.selected_mode)
