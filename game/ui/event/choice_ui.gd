extends Button
class_name ChoiceUI

#Noed customisé avec les info dans le choice donné dans le setup
@onready var name_label: Label = %NameLabel
@onready var texture_rect: TextureRect = %TextureRect
@onready var cost_gain_label: Label = %CostGainLabel
@onready var money_label: Label = %MoneyLabel

# Color of the money when the choice costs money
const COST_COLOR: Color = Color(0.75, 0.2, 0.2)

#Sauvegarde du choice donné dans le setup pour le renvoyer plus tard
var _choice : Choice

#Declaration du signal clicked
signal clicked(choice: Choice)

func _ready() -> void:
	# We put the chosen highlighter color on the card
	Highlighter.apply(self)

	# When the mouse goes on the card it gets highlighted, and when it leaves it is not anymore
	mouse_entered.connect(grab_focus)
	mouse_exited.connect(release_focus)

	# When the card is pressed, we call _on_pressed
	pressed.connect(_on_pressed)

func setup(newChoice : Choice) -> void :
	if(!is_node_ready()):
		await ready;
	_choice = newChoice

	name_label.text = newChoice.get_choice_name()
	texture_rect.texture = newChoice.get_image()
	# When the choice is free, we only write "Gratuit"
	# The "Coût :" label is hidden, otherwise its empty space pushes "Gratuit" to the right
	if newChoice.get_money_impact() == 0 :
		cost_gain_label.visible = false
		money_label.text = "Gratuit"
		return
	cost_gain_label.visible = true
	if newChoice.get_money_impact() < 0 :
		cost_gain_label.text = "Coût :"
		money_label.add_theme_color_override("font_color", COST_COLOR)
	else :
		cost_gain_label.text = "Gain :"
	money_label.text = str(abs(newChoice.get_money_impact())) + " €"


# Plays the click sound and sends the choice of this card
func _on_pressed() -> void:
	AudioManager.play_click()
	clicked.emit(_choice)
