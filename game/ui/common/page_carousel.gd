# Shows one page at a time, with an arrow on each side to go to the previous or the next page
# The pages change with a short fade and slide, and the carousel remembers which pages were seen
# Used by the briefing and the tutorial
extends Node
class_name PageCarousel

# Emitted each time a new page is shown
signal page_changed(index: int)
# Emitted once, when every page has been shown at least one time
signal all_pages_seen

# Time of the fade, and distance of the slide in pixels
const FADE_TIME: float = 0.15
const SLIDE_DISTANCE: float = 60.0

# The two arrows and the "1 / 4" text, chosen in the scene
@export var previous_button: Button
@export var next_button: Button
@export var page_label: Label

# All the pages, only the current one is visible
# The hidden pages do not take any space, so the panel takes the size of the current page
var _pages: Array[Control] = []
var _current_index: int = 0
# One value for each page: true once the page has been shown
var _seen_pages: Array[bool] = []
# True during the change of page, so a second click does not start another one
var _is_moving: bool = false


func _ready() -> void:
	# When the mouse goes on an arrow it gets highlighted, and when it leaves it is not anymore
	previous_button.mouse_entered.connect(previous_button.grab_focus)
	previous_button.mouse_exited.connect(previous_button.release_focus)
	next_button.mouse_entered.connect(next_button.grab_focus)
	next_button.mouse_exited.connect(next_button.release_focus)

	# When an arrow is pressed, we show the previous or the next page
	previous_button.pressed.connect(_show_previous)
	next_button.pressed.connect(_show_next)


# The left and right keys of the keyboard also change the page
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_left"):
		_show_previous()
		get_viewport().set_input_as_handled()
	elif event.is_action_pressed("ui_right"):
		_show_next()
		get_viewport().set_input_as_handled()


# Gives the pages to the carousel and shows the first one
func set_pages(new_pages: Array[Control]) -> void:
	_pages = new_pages
	_seen_pages.clear()
	for page in _pages:
		page.visible = false
		_seen_pages.append(false)
	_current_index = 0
	_pages[0].visible = true
	_on_page_shown()


# Shows the page before the current one
func _show_previous() -> void:
	_go_to_page(_current_index - 1)


# Shows the page after the current one
func _show_next() -> void:
	_go_to_page(_current_index + 1)


# True when the current page is the last one
func is_last_page() -> bool:
	return _current_index == _pages.size() - 1


# Hides the current page and shows the page number index, with the animation
func _go_to_page(index: int) -> void:
	if _is_moving or index < 0 or index >= _pages.size():
		return
	_is_moving = true
	AudioManager.play_click()
	# 1 when we go to the right, -1 when we go to the left
	var direction: float = 1.0 if index > _current_index else -1.0
	var old_page: Control = _pages[_current_index]
	var page_x: float = old_page.position.x

	# The old page fades and leaves on the other side
	var tween: Tween = create_tween().set_parallel(true)
	tween.tween_property(old_page, "modulate:a", 0.0, FADE_TIME)
	tween.tween_property(old_page, "position:x", page_x - SLIDE_DISTANCE * direction, FADE_TIME)
	await tween.finished
	old_page.visible = false
	old_page.modulate.a = 1.0

	# The new page is shown invisible, and we wait one frame so the container puts it in place
	# The panel changes its size during this frame, to fit the new page
	_current_index = index
	var new_page: Control = _pages[index]
	new_page.modulate.a = 0.0
	new_page.visible = true
	await get_tree().process_frame
	page_x = new_page.position.x

	# Then it comes from the side where the arrow is, and appears
	new_page.position.x = page_x + SLIDE_DISTANCE * direction
	tween = create_tween().set_parallel(true).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_property(new_page, "modulate:a", 1.0, FADE_TIME)
	tween.tween_property(new_page, "position:x", page_x, FADE_TIME)
	await tween.finished
	_is_moving = false
	_on_page_shown()


# Updates the arrows and the page number, and remembers that the page was seen
func _on_page_shown() -> void:
	page_label.text = "%d / %d" % [_current_index + 1, _pages.size()]
	# The arrows are greyed on the first and the last page
	previous_button.disabled = _current_index == 0
	next_button.disabled = is_last_page()
	if previous_button.disabled:
		previous_button.release_focus()
	if next_button.disabled:
		next_button.release_focus()

	var was_all_seen: bool = not _seen_pages.has(false)
	_seen_pages[_current_index] = true
	page_changed.emit(_current_index)
	if not was_all_seen and not _seen_pages.has(false):
		all_pages_seen.emit()
