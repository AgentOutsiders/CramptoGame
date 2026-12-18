# Animated background of the game, it follows the seasons of the school year
# Each picture is a sprite sheet made from a GIF: frames of 480x270 pixels, 12 per row
extends TextureRect
class_name SeasonBackground

const FOLDER: String = "res://assets/background/season/"
# Backgrounds of the school year, from September to June
const FILES: Array[String] = [
	"01_september_back_to_school.png",
	"02_october_autumn.png",
	"03_october_rain.png",
	"04_october_halloween_night.png",
	"05_november_fog.png",
	"06_december_first_snow.png",
	"07_december_christmas_night.png",
	"08_january_winter.png",
	"09_february_thaw.png",
	"10_april_spring.png",
	"11_may_rainbow.png",
	"12_june_summer.png",
	"13_june_fireflies_night.png",
]
# The first 7 backgrounds go with the first semester (September to Christmas), the others with the second one
const FIRST_SEMESTER_BACKGROUNDS: int = 7

# Size of the frames in the sprite sheet, and time of one frame like in the GIF
const FRAME_WIDTH: int = 480
const FRAME_HEIGHT: int = 270
const COLUMNS: int = 12
const FRAME_TIME: float = 0.08

# Sprite sheet to show instead of the season one, used by the menus before the game starts
@export var sheet: Texture2D

# Part of the sprite sheet shown on the screen, we move it to play the animation
var _atlas: AtlasTexture
var _frame: int = 0
# Number of frames, found from the size of the sprite sheet
var _frame_count: int = 1
var _time: float = 0.0


func _ready() -> void:
	# We choose the background of the current week, it follows the calendar of the semester
	var index: int = GameManager.get_season_index()
	index = clampi(index, 0, FILES.size() - 1)

	if sheet != null:
		use_sheet(sheet)
	else:
		use_sheet(load(FOLDER + FILES[index]))


# Shows another sprite sheet, used for example by the end screen to show the background of the defeat
func use_sheet(new_sheet: Texture2D) -> void:
	_atlas = AtlasTexture.new()
	_atlas.atlas = new_sheet
	# The sheets do not all have the same number of frames, so we count the rows of the sheet
	_frame_count = COLUMNS * floori(_atlas.atlas.get_height() / float(FRAME_HEIGHT))
	# The first frame depends on the time since the game was launched,
	# so the animation goes on without starting again when the screen changes
	_frame = floori(Time.get_ticks_msec() / (FRAME_TIME * 1000.0)) % _frame_count
	_show_frame(_frame)
	texture = _atlas


# Shows a still picture instead of an animation, at its full size
func use_picture(picture: Texture2D) -> void:
	texture = picture
	set_process(false)


# Called every frame, goes to the next picture of the animation every FRAME_TIME seconds
func _process(delta: float) -> void:
	_time = _time + delta
	if _time >= FRAME_TIME:
		_time = _time - FRAME_TIME
		_frame = (_frame + 1) % _frame_count
		_show_frame(_frame)


# Shows one frame by moving the visible part of the sprite sheet
func _show_frame(number: int) -> void:
	var x: int = (number % COLUMNS) * FRAME_WIDTH
	var y: int = floori(number / float(COLUMNS)) * FRAME_HEIGHT
	_atlas.region = Rect2(x, y, FRAME_WIDTH, FRAME_HEIGHT)
