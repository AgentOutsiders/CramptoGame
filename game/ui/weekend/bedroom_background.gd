# Bedroom of the week-end screen, it follows the seasons of the school year like SeasonBackground
# Each season has a full picture of the room, and a small sprite sheet with the animated window
# The window sheet is transparent where nothing moves, so the room picture stays visible under it
extends TextureRect
class_name BedroomBackground

const FOLDER: String = "res://assets/background/weekend/bedroom/"
const ROOM_SIZE: Vector2 = Vector2(1920, 1080)
# Part of the room picture covered by the window animation, in pixels of the room picture
const WINDOW_RECT: Rect2 = Rect2(176, 92, 708, 464)

# Size of the frames in the window sheet (4 times smaller than the room), and time of one frame
const FRAME_WIDTH: int = 177
const FRAME_HEIGHT: int = 116
const COLUMNS: int = 12
const FRAME_TIME: float = 0.08

# Picture over the room that shows the window animation
var window: TextureRect
var atlas: AtlasTexture
var frame: int = 0
var frame_count: int = 1
var time: float = 0.0


func _ready() -> void:
	# Same choice as SeasonBackground: one room for every 4 weeks
	var index: int = floori((GameManager.current_week - 1) / float(SeasonBackground.WEEKS_PER_BACKGROUND))
	index = clampi(index, 0, SeasonBackground.FILES.size() - 1)
	var file: String = SeasonBackground.FILES[index].get_basename()
	texture = load(FOLDER + file + ".png")

	atlas = AtlasTexture.new()
	atlas.atlas = load(FOLDER + file + "_window.png")
	frame_count = COLUMNS * floori(atlas.atlas.get_height() / float(FRAME_HEIGHT))

	# The window follows the room picture when the screen is resized, because the anchors are in percent
	window = TextureRect.new()
	window.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	window.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	window.mouse_filter = Control.MOUSE_FILTER_IGNORE
	window.anchor_left = WINDOW_RECT.position.x / ROOM_SIZE.x
	window.anchor_top = WINDOW_RECT.position.y / ROOM_SIZE.y
	window.anchor_right = WINDOW_RECT.end.x / ROOM_SIZE.x
	window.anchor_bottom = WINDOW_RECT.end.y / ROOM_SIZE.y
	window.texture = atlas
	add_child(window)

	# The first frame depends on the time since the game was launched, like SeasonBackground
	frame = floori(Time.get_ticks_msec() / (FRAME_TIME * 1000.0)) % frame_count
	show_frame(frame)


# Called every frame, goes to the next picture of the animation every FRAME_TIME seconds
func _process(delta: float) -> void:
	time = time + delta
	if time >= FRAME_TIME:
		time = time - FRAME_TIME
		frame = (frame + 1) % frame_count
		show_frame(frame)


# Shows one frame by moving the visible part of the window sheet
func show_frame(number: int) -> void:
	var x: int = (number % COLUMNS) * FRAME_WIDTH
	var y: int = floori(number / float(COLUMNS)) * FRAME_HEIGHT
	atlas.region = Rect2(x, y, FRAME_WIDTH, FRAME_HEIGHT)
