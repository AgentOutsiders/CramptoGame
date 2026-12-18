# Short animation at the start of a screen: a paper with a big text falls in the middle,
# a highlighter stroke is drawn under the text, it stays a moment, then it flies away
# and the elements of the screen appear one after the other
extends Control
class_name ScreenIntro

# Emitted when the animation is over and the player can play
signal finished

# Times of the animation in seconds
const DROP_TIME: float = 0.45
const STROKE_TIME: float = 0.35
const STAY_TIME: float = 1.0
const LEAVE_TIME: float = 0.4
const REVEAL_TIME: float = 0.3
# Time between two elements of the screen that appear
const REVEAL_DELAY: float = 0.12

# Distance the paper travels when it falls and when it flies away
const PAPER_TRAVEL: float = 700.0
# Size the elements of the screen have when they start to appear, they grow to their real size
const REVEAL_START_SCALE: float = 0.92
# Space added around the text by the highlighter stroke
const STROKE_EXTRA_WIDTH: float = 90.0

# Nodes of the scene, found with their unique name thanks to the % sign
@onready var _dim_rect: ColorRect = %DimRect
@onready var _paper: PanelContainer = %IntroPaper
@onready var _stroke: NinePatchRect = %IntroStroke
@onready var _intro_label: Label = %IntroLabel


# Plays the whole animation with the text, then shows the nodes of the list
func play(text: String, nodes_to_reveal: Array[Control]) -> void:
	# The intro is visible and stops the clicks on the screen behind it
	visible = true
	# The dark veil disappears at the end of the animation, so we show it again in case the intro is played twice
	_dim_rect.modulate.a = 1.0
	_intro_label.text = text

	# The stroke takes the chosen highlighter color, and is as wide as the text
	_stroke.texture = Highlighter.get_image("credits_highlight.png")
	var font: Font = _intro_label.get_theme_font("font")
	var font_size: int = _intro_label.get_theme_font_size("font_size")
	var text_width: float = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
	_stroke.custom_minimum_size.x = text_width + STROKE_EXTRA_WIDTH

	# The elements of the screen are invisible and a bit smaller at the start
	for node in nodes_to_reveal:
		node.modulate.a = 0.0

	# We wait one frame so the containers have placed the paper and the stroke
	await get_tree().process_frame
	var center_y: float = _paper.position.y

	# The stroke grows from its left side, like a highlighter going from left to right
	_stroke.pivot_offset = Vector2(0, _stroke.size.y / 2)
	_stroke.scale.x = 0.0

	# 1. The paper falls from the top of the screen and bounces a little in the middle
	_paper.position.y = center_y - PAPER_TRAVEL
	var drop: Tween = create_tween()
	drop.tween_property(_paper, "position:y", center_y, DROP_TIME).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await drop.finished

	# 2. The highlighter stroke is drawn under the text
	var draw: Tween = create_tween()
	draw.tween_property(_stroke, "scale:x", 1.0, STROKE_TIME).set_ease(Tween.EASE_OUT)
	await draw.finished

	# 3. The paper stays a moment so the player can read it
	await get_tree().create_timer(STAY_TIME).timeout

	# 4. The paper flies to the top and the dark veil disappears, at the same time
	var leave: Tween = create_tween().set_parallel(true)
	leave.tween_property(_paper, "position:y", center_y - PAPER_TRAVEL, LEAVE_TIME).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_IN)
	leave.tween_property(_dim_rect, "modulate:a", 0.0, LEAVE_TIME)

	# 5. The elements of the screen appear one after the other and grow to their real size
	for i in range(nodes_to_reveal.size()):
		var node: Control = nodes_to_reveal[i]
		# The node grows from its center
		node.pivot_offset = node.size / 2
		node.scale = Vector2(REVEAL_START_SCALE, REVEAL_START_SCALE)
		var delay: float = LEAVE_TIME * 0.5 + i * REVEAL_DELAY
		leave.tween_property(node, "modulate:a", 1.0, REVEAL_TIME).set_delay(delay)
		leave.tween_property(node, "scale", Vector2.ONE, REVEAL_TIME).set_delay(delay).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await leave.finished

	# The intro is over, we hide it so the clicks go to the screen again
	visible = false
	finished.emit()
