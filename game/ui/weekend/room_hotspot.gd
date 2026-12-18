# Object of the room that the player can click, like the bed or the computer
# When the mouse is on it, the object gets an outline in the highlighter color
# A small dark tag floats over it and says what the object does
extends Control
class_name RoomHotspot

# Emitted when the player clicks on the object
signal pressed

# Size of the room picture, the place of the object is given in its pixels
const ROOM_SIZE: Vector2 = Vector2(1920, 1080)
# Dark background of the tag, a bit transparent so the room is still seen
const TAG_COLOR: Color = Color(0, 0, 0, 0.75)
# The tag goes up and down by this many pixels, in this many seconds
const FLOAT_HEIGHT: float = 6.0
const FLOAT_TIME: float = 1.2

# Place of the object in the room picture
@export var room_rect: Rect2
# White outline drawn around the object, and picture whose shape is the clickable part
@export var outline: Texture2D
@export var click_mask: Texture2D
# Text of the floating tag
@export var tag_text: String = ""
# true: the tag is under the object instead of over it
@export var tag_below: bool = false
# Moves the tag from its normal place, used when something else is over the object
@export var tag_offset: Vector2 = Vector2.ZERO

# true while the mouse is on the object
var _hovered: bool = false
# Clickable pixels of the object, made from the click mask
var _bitmap: BitMap
var _tag: PanelContainer


func _ready() -> void:
	# The object follows the room picture when the window is resized, because the anchors are in percent
	anchor_left = room_rect.position.x / ROOM_SIZE.x
	anchor_top = room_rect.position.y / ROOM_SIZE.y
	anchor_right = room_rect.end.x / ROOM_SIZE.x
	anchor_bottom = room_rect.end.y / ROOM_SIZE.y
	offset_left = 0
	offset_top = 0
	offset_right = 0
	offset_bottom = 0
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	# The outline is pixel art, so its pixels stay sharp
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST

	_bitmap = BitMap.new()
	_bitmap.create_from_image_alpha(click_mask.get_image())

	_make_tag()

	# When the mouse goes on the object it gets an outline, and when it leaves it is removed
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)


# Creates the dark tag with its text, and makes it float up and down
func _make_tag() -> void:
	_tag = PanelContainer.new()
	var style: StyleBoxFlat = StyleBoxFlat.new()
	style.bg_color = TAG_COLOR
	style.set_corner_radius_all(6)
	style.content_margin_left = 14
	style.content_margin_right = 14
	style.content_margin_top = 6
	style.content_margin_bottom = 6
	_tag.add_theme_stylebox_override("panel", style)
	# The tag must not take the clicks of the object under it
	_tag.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_tag)

	var label: Label = Label.new()
	label.text = tag_text
	label.add_theme_font_size_override("font_size", 20)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_tag.add_child(label)

	# The tag size is known one frame later, then it is put over or under the object
	await get_tree().process_frame
	_place_tag()
	resized.connect(_place_tag)

	# The tag goes up and down in a loop, slowly at each end
	var tween: Tween = create_tween().set_loops().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(_tag, "position:y", _tag.position.y - FLOAT_HEIGHT, FLOAT_TIME)
	tween.tween_property(_tag, "position:y", _tag.position.y, FLOAT_TIME)


# Puts the tag in the middle, over or under the object
func _place_tag() -> void:
	var x: float = (size.x - _tag.size.x) / 2.0
	var y: float = -_tag.size.y - 8.0
	if tag_below:
		y = size.y + 8.0
	_tag.position = Vector2(x, y) + tag_offset


# Only the pixels of the object can be clicked, not the whole rectangle around it
func _has_point(point: Vector2) -> bool:
	if _bitmap == null or size.x <= 0 or size.y <= 0:
		return false
	var mask_size: Vector2 = Vector2(_bitmap.get_size())
	var mask_point: Vector2i = Vector2i(point / size * mask_size)
	if mask_point.x < 0 or mask_point.y < 0 or mask_point.x >= mask_size.x or mask_point.y >= mask_size.y:
		return false
	return _bitmap.get_bitv(mask_point)


# Draws the outline in the highlighter color when the mouse is on the object
func _draw() -> void:
	if _hovered:
		draw_texture_rect(outline, Rect2(Vector2.ZERO, size), false, Highlighter.get_color())


# A left click on the object sends the pressed signal
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		accept_event()
		pressed.emit()


func _on_mouse_entered() -> void:
	_hovered = true
	queue_redraw()


func _on_mouse_exited() -> void:
	_hovered = false
	queue_redraw()
