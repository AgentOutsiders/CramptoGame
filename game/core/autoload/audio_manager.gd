# Autoload that plays the sound effects in every scene
# Other scripts call it with AudioManager.play_click() for example
extends Node

# Default volume in percent, used at every launch
const DEFAULT_SFX: float = 80.0

# Player for the click sound, created in _ready
var _click_player: AudioStreamPlayer
# Player for the cash register sound of the shop
var _cash_player: AudioStreamPlayer

# Current volume of the sound effects
var sfx_volume: float = DEFAULT_SFX


# Called once when the game starts
func _ready() -> void:
	# We create the player for the click sound and put it on the SFX bus
	_click_player = AudioStreamPlayer.new()
	_click_player.stream = load("res://assets/sounds/press_button.mp3")
	_click_player.bus = "SFX"
	add_child(_click_player)

	# We create the player for the cash register sound, also on the SFX bus
	_cash_player = AudioStreamPlayer.new()
	_cash_player.stream = load("res://assets/sounds/cash_register.mp3")
	_cash_player.bus = "SFX"
	add_child(_cash_player)

	# We set the default volume
	set_sfx_volume(DEFAULT_SFX)


# Plays the click sound when a button is pressed
func play_click() -> void:
	_click_player.play()


# Plays the cash register sound when something is bought or sold in the shop
func play_cash() -> void:
	_cash_player.play()


# Changes the volume of the sound effects
func set_sfx_volume(value: float) -> void:
	sfx_volume = value
	_set_bus_volume("SFX", value)


# Changes the volume of an audio bus with a value between 0 and 100
func _set_bus_volume(bus_name: String, value: float) -> void:
	var bus_index: int = AudioServer.get_bus_index(bus_name)

	# Godot uses decibels, so we convert the percent into decibels
	var volume_db: float = linear_to_db(value / 100.0)
	AudioServer.set_bus_volume_db(bus_index, volume_db)

	# At 0 we mute the bus completely
	if value <= 0:
		AudioServer.set_bus_mute(bus_index, true)
	else:
		AudioServer.set_bus_mute(bus_index, false)
