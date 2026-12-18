# Card of a choice: its category, its name and what it costs (a price or an item), in the middle of the card
# What the choice changes is shown in the window that opens when the card is clicked
# An unavailable choice stays visible in grey, with a stamp and the reason
extends Button
class_name ChoiceUI

@onready var _category_container: HBoxContainer = %CategoryHBoxContainer
@onready var _category_texture_rect: TextureRect = %CategoryTextureRect
@onready var _category_label: Label = %CategoryLabel
@onready var _name_label: Label = %NameLabel
@onready var _cost_label: Label = %CostLabel
@onready var _lock_stamp_label: Label = %LockStampLabel
@onready var _lock_reason_label: Label = %LockReasonLabel

# Faded look of the name and the category of an unavailable card
const LOCKED_MODULATE: Color = Color(1, 1, 1, 0.5)
# Ink of the money: red for a price, green for a gain (the same green as the money tag), and blue for the item the choice uses
const PRICE_COLOR: Color = Color(0.72, 0.13, 0.13, 1)
const GAIN_COLOR: Color = Color(0.2, 0.55, 0.25, 1)
const ITEM_COLOR: Color = Color(0.13, 0.33, 0.66, 1)
# Angle of the "Indisponible" stamp, in radians
const STAMP_ANGLE: float = -0.12
# The card grows a little when the mouse is on it
const HOVER_SCALE: float = 1.04
const HOVER_TIME: float = 0.12

# Choice shown by the card, sent with the clicked signal
var _choice : Choice
# Tween of the card growing and shrinking, kept to stop it when the mouse moves quickly
var _hover_tween: Tween

# Emitted when the card is clicked, with its choice
signal clicked(choice: Choice)

func _ready() -> void:
	# We put the chosen highlighter color on the card
	Highlighter.apply(self)

	# When the mouse goes on the card, its name is highlighted and the card grows a little
	mouse_entered.connect(_on_mouse_entered)
	mouse_exited.connect(_on_mouse_exited)

	# When the card is pressed, we call _on_pressed
	pressed.connect(_on_pressed)


# Fills the card with the choice
func setup(choice: Choice) -> void:
	if not is_node_ready():
		await ready
	_choice = choice

	_name_label.text = choice.get_choice_name()
	_show_category(choice.get_category())
	_show_cost(choice)

	var locked_reason: String = choice.get_locked_reason()
	if locked_reason != "":
		_show_locked(locked_reason)


# Writes under the name the money the choice costs or brings, or the item it uses
# Nothing is written when the choice changes no money, or when it is unavailable (its reason already says it)
func _show_cost(choice: Choice) -> void:
	_cost_label.visible = false
	if not choice.is_available():
		return
	var item: Item = choice.get_required_item()
	if item != null:
		_cost_label.text = "Avec : " + item.get_item_name()
		_cost_label.add_theme_color_override("font_color", ITEM_COLOR)
		_cost_label.visible = true
	elif choice.get_money_impact() != 0:
		_cost_label.text = "%+d €" % choice.get_money_impact()
		_cost_label.add_theme_color_override("font_color", GAIN_COLOR if choice.get_money_impact() > 0 else PRICE_COLOR)
		_cost_label.visible = true


# Writes the category with its color and its icon, nothing for the choices without a category
func _show_category(category: ChoiceCategory.Type) -> void:
	_category_container.visible = category != ChoiceCategory.Type.NONE
	_category_label.text = ChoiceCategory.display_name(category).to_upper()
	_category_label.add_theme_color_override("font_color", ChoiceCategory.get_color(category))
	_category_texture_rect.texture = ChoiceCategory.get_icon(category)
	_category_texture_rect.visible = _category_texture_rect.texture != null


# Grey card: a red stamp says it is unavailable and why
func _show_locked(reason: String) -> void:
	disabled = true
	mouse_default_cursor_shape = Control.CURSOR_FORBIDDEN
	_category_container.modulate = LOCKED_MODULATE
	_name_label.modulate = LOCKED_MODULATE
	_lock_stamp_label.visible = true
	_lock_reason_label.visible = true
	_lock_reason_label.text = reason
	# The stamp is a bit turned, like a real stamp on a sheet of paper
	await get_tree().process_frame
	_lock_stamp_label.pivot_offset = _lock_stamp_label.size / 2
	_lock_stamp_label.rotation = STAMP_ANGLE


# The name gets a highlighter stroke and the card grows
func _on_mouse_entered() -> void:
	if disabled:
		return
	_name_label.add_theme_stylebox_override("normal", _make_highlight_box())
	_scale_card(HOVER_SCALE)


func _on_mouse_exited() -> void:
	_name_label.remove_theme_stylebox_override("normal")
	if not disabled:
		_scale_card(1.0)


# Changes the size of the card from its center, the container does not move it
func _scale_card(target: float) -> void:
	if _hover_tween:
		_hover_tween.kill()
	pivot_offset = size / 2
	_hover_tween = create_tween()
	_hover_tween.tween_property(self, "scale", Vector2(target, target), HOVER_TIME).set_ease(Tween.EASE_OUT)


# Highlighter stroke behind the name, in the color chosen in the settings
func _make_highlight_box() -> StyleBoxTexture:
	var box: StyleBoxTexture = StyleBoxTexture.new()
	box.texture = Highlighter.get_image("credits_highlight.png")
	box.texture_margin_left = 48
	box.texture_margin_right = 64
	# Without these margins, the stroke would push the text to the right
	box.content_margin_left = 0
	box.content_margin_right = 0
	box.content_margin_top = 0
	box.content_margin_bottom = 0
	return box


# Plays the click sound and sends the choice of this card
func _on_pressed() -> void:
	AudioManager.play_click()
	clicked.emit(_choice)
