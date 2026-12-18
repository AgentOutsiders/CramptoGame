# Paper tag with the money of the player, used on the day, test and week-end screens
# The second line shows what the player earns or pays every 4 weeks, the details are shown on hover
extends PanelContainer
class_name MoneyTag

# Colors of the amount: green when the player has enough money, orange when it is medium, red when it is low
const GOOD_COLOR: Color = Color(0.2, 0.55, 0.25)
const MEDIUM_COLOR: Color = Color(0.85, 0.45, 0.05)
const LOW_COLOR: Color = Color(0.75, 0.2, 0.2)
# Colors of the lines in the hover bubble, light so they can be read on its dark background
const EARN_COLOR: Color = Color(0.3, 0.85, 0.4)
const PAY_COLOR: Color = Color(1, 0.45, 0.45)
const BUBBLE_TEXT_COLOR: Color = Color(0.85, 0.88, 0.95)

@onready var _amount_label: Label = %AmountLabel
@onready var _monthly_label: Label = %MonthlyLabel


# Writes the money of the player with a color that shows if it is enough
# Under one month of payments the money is low, under two months it is medium
func show_money(money: int) -> void:
	_amount_label.text = str(money) + " €"
	var cost: int = -GameManager.get_monthly_balance()
	if money < cost:
		_amount_label.add_theme_color_override("font_color", LOW_COLOR)
	elif money < cost * 2:
		_amount_label.add_theme_color_override("font_color", MEDIUM_COLOR)
	else:
		_amount_label.add_theme_color_override("font_color", GOOD_COLOR)
	_show_monthly()


# Writes the monthly total: green with a + when the player earns money, red when they lose some
func _show_monthly() -> void:
	var balance: int = GameManager.get_monthly_balance()
	_monthly_label.text = _format(balance)
	if balance >= 0:
		_monthly_label.add_theme_color_override("font_color", GOOD_COLOR)
	else:
		_monthly_label.add_theme_color_override("font_color", LOW_COLOR)
	# A tooltip only shows when its text is not empty, the real content is made in _make_custom_tooltip
	tooltip_text = "details"


# Writes an amount with its sign: "+50 €" or "-500 €"
func _format(amount: int) -> String:
	if amount > 0:
		return "+" + str(amount) + " €"
	return str(amount) + " €"


# Bubble shown on hover: one line for each thing paid or earned, then when the next payment is made
func _make_custom_tooltip(_for_text: String) -> Object:
	var box: VBoxContainer = VBoxContainer.new()
	box.add_theme_constant_override("separation", 8)
	box.add_child(_make_line("Toutes les 4 semaines :", BUBBLE_TEXT_COLOR))
	for line in GameManager.get_monthly_lines():
		var color: Color = EARN_COLOR if line[1] >= 0 else PAY_COLOR
		box.add_child(_make_line("  " + line[0] + " : " + _format(line[1]), color))
	box.add_child(_make_line("Prochain paiement " + _next_payment_text(), BUBBLE_TEXT_COLOR))
	return box


# Says when the next payment is made: "dans 2 semaines", "dans 1 semaine" or "à la fin de cette semaine"
func _next_payment_text() -> String:
	var weeks_left: int = GameManager.get_next_payment_week() - GameManager.current_week
	if weeks_left == 0:
		return "à la fin de cette semaine"
	if weeks_left == 1:
		return "dans 1 semaine"
	return "dans " + str(weeks_left) + " semaines"


# One line of text of the hover bubble
func _make_line(text: String, color: Color) -> Label:
	var label: Label = Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", 20)
	label.add_theme_color_override("font_color", color)
	return label
