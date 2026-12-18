# Shop of the week-end: the player buys the items of the week and sells the ones they own
# Each item changes some stats, the panel in the middle shows the stats of the player
extends Control
class_name Shop

# Money of the player in the shop, given back to GameManager when the player leaves
var _current_money: int = 0
# Item -> quantity (int)
var _owned_items: Dictionary = {}
# Item -> OwnedItemSlot
var _owned_panels: Dictionary = {}
# Money shown on screen, it moves step by step towards _current_money during the animation
var _displayed_money: int = 0
var _money_tween: Tween

@onready var _shop_items_grid: GridContainer = $ShopItemsMargin/ShopItemsScroll/ShopItemsGrid
@onready var _purchase_confirmation_popup: PopupPanel = $PurchaseConfirmationPopup
@onready var _notification_timer: Timer = $NotificationTimer
@onready var _notification_label: Label = $NotificationMargin/NotificationLabel
@onready var _money_label: Label = $MoneyPanel/MoneyGrid/MoneyLabel
@onready var _owned_items_grid: GridContainer = $OwnedItemsMargin/OwnedItemsPanel/OwnedItemsVBox/OwnedItemsScroll/OwnedItemsGrid
@onready var _stats_informations: Informations = $StatsMargin/StatsPanel/StatsInformations
@onready var _back_button: Button = $BackButton


# PackedScene = the Godot type for "a .tscn file loaded in memory, ready to be duplicated (instantiated)"
# preload to load the scene at compile time and not at runtime
const ITEM_BUTTON_SCENE: PackedScene = preload("res://ui/shop/item_button.tscn")
const OWNED_ITEM_SLOT_SCENE: PackedScene = preload("res://ui/shop/owned_item_slot.tscn")
const WEEKEND_PATH: String = "res://ui/weekend/weekend.tscn"

func _ready() -> void:
	_setup(GameManager.money, GameManager.inventory, GameManager.stats)

	for item in GameManager.current_shop_items:
		var button: ItemButton = ITEM_BUTTON_SCENE.instantiate()
		_shop_items_grid.add_child(button)
		# calls setup() in item_button.gd, which fills the button with an item and a text
		button.setup(item)
		# when the button's signal is fired = connected to _on_item_selected()
		button.item_selected.connect(_on_item_selected)

	_purchase_confirmation_popup.purchase_confirmed.connect(_on_purchase_confirmed)
	_notification_timer.timeout.connect(_on_notification_timeout)

	# When the button at the bottom right is pressed, we go back to the week-end
	_back_button.pressed.connect(_on_back_pressed)

# Gives the player's data to the shop, to call when the shop opens.
# money: the player's money
# owned_items: Item -> quantity owned
# stats: StatType.Type -> value (gauges and multipliers)
func _setup(money: int, owned_items: Dictionary, stats: Dictionary) -> void:
	_current_money = money
	# Stop the old animation so it does not write over the new money
	if _money_tween:
		_money_tween.kill()
	_set_displayed_money(_current_money)

	# remove the slots of the old inventory before showing the new one
	for item in _owned_panels:
		_owned_panels[item].queue_free()
	_owned_panels.clear()
	_owned_items.clear()
	for item in owned_items:
		_create_owned_slot(item)
		_owned_items[item] = owned_items[item]
		_owned_panels[item].set_amount(_owned_items[item])

	_stats_informations.set_values(stats)

# Item -> quantity owned (copy: changing it does not change the shop)
func _get_owned_items() -> Dictionary:
	return _owned_items.duplicate()

func _on_item_selected(item: Item) -> void:
	_purchase_confirmation_popup.show_item(item, _stats_informations, _owned_items.get(item, 0))
	
func _on_purchase_confirmed(item: Item, quantity: int) -> void:
	if quantity == 0:
		return
	# first check if the purchase is possible
	var total_price: int = quantity * int(item.get_price())
	if total_price > _current_money:
		_notification_label.add_theme_color_override("font_color", Color(0.962, 0.0, 0.0, 1.0))
		_show_notification("Pas assez d'argent !")
		return

	var current_amount: int = _owned_items.get(item, 0)
	if not GameManager.buy_item(item, quantity):
		_notification_label.add_theme_color_override("font_color", Color(0.962, 0.0, 0.0, 1.0))
		_show_notification("Impossible d'en avoir plus !")
		return

	# Buying can end the game, for example by depression when the sleep goes down
	# The end screen is then already loading, so the shop must stop here
	if GameManager.is_game_over:
		return

	var added_quantity: int = int(GameManager.inventory.get(item, 0)) - current_amount
	if added_quantity == 0:
		return

	_add_owned_item(item, added_quantity)
	_current_money = GameManager.money
	_change_money_to_global()
	AudioManager.play_cash()

	# each copy actually bought applies its bonus to the matching gauge
	for modifier in item.get_stat_modifiers():
		_stats_informations.add_stat(modifier.get_stat_type(), modifier.get_flat_bonus() * added_quantity)
		_stats_informations.add_multiplier(modifier.get_stat_type(), modifier.get_multiplier_bonus() * added_quantity)

	_notification_label.add_theme_color_override("font_color", Color(0.01, 0.82, 0.0, 1.0))

	if added_quantity < quantity:
		_show_notification("Seulement %d ajouté(s) (limite atteinte)" % added_quantity)
	else:
		_show_notification("Achat effectué !")
	
# Adds the copies bought to the owned items grid
func _add_owned_item(item: Item, quantity: int) -> void:
	var current_amount: int = _owned_items.get(item, 0)
	var quantity_to_add: int = min(quantity, item.get_max_owned() - current_amount)

	if quantity_to_add <= 0:
		_notification_label.add_theme_color_override("font_color", Color(0.962, 0.0, 0.0, 1.0))
		_show_notification("Impossible d'en avoir plus !")
		return

	if not _owned_items.has(item):
		_create_owned_slot(item)

	_owned_items[item] = current_amount + quantity_to_add
	_owned_panels[item].set_amount(_owned_items[item])

# creates the slot of an item in the owned items grid
func _create_owned_slot(item: Item) -> void:
	var panel: OwnedItemSlot = OWNED_ITEM_SLOT_SCENE.instantiate()
	panel.slot_clicked.connect(_on_owned_slot_clicked)
	panel.sell_confirmed.connect(_on_sell_confirmed)
	_owned_items_grid.add_child(panel)
	panel.setup(item)
	_owned_panels[item] = panel

func _on_owned_slot_clicked(item: Item) -> void:
	_owned_panels[item].open_sell_popup(_stats_informations)

func _on_sell_confirmed(item: Item, quantity: int) -> void:
	# a sold item only gives back part of its price (see Item.get_sell_price())
	GameManager.sell_item(item, quantity)
	# Selling can also end the game, then the shop must stop here
	if GameManager.is_game_over:
		return
	_current_money = GameManager.money
	_change_money_to_global()
	AudioManager.play_cash()
	_notification_label.add_theme_color_override("font_color", Color(0.01, 0.82, 0.0, 1.0))
	_show_notification("Vente effectuée !")

	# remove the bonus of each copy sold
	for modifier in item.get_stat_modifiers():
		_stats_informations.add_stat(modifier.get_stat_type(), -modifier.get_flat_bonus() * quantity)
		_stats_informations.add_multiplier(modifier.get_stat_type(), -modifier.get_multiplier_bonus() * quantity)

	_owned_items[item] -= quantity
	if _owned_items[item] <= 0:
		# no copy left: remove the slot from the grid
		_owned_items.erase(item)
		_owned_panels[item].queue_free()
		_owned_panels.erase(item)
	else:
		_owned_panels[item].set_amount(_owned_items[item])

func _change_money_to_global() -> void:
	if _money_tween:
		_money_tween.kill()
	_money_tween = create_tween()
	_money_tween.tween_method(_set_displayed_money, float(_displayed_money), float(_current_money), 0.6)

func _on_back_pressed() -> void:
	GameManager.money = _current_money
	GameManager.inventory = _get_owned_items()
	get_tree().change_scene_to_file(WEEKEND_PATH)

# Writes the money in the label, called at each step of the animation
func _set_displayed_money(value: float) -> void:
	_displayed_money = int(round(value))
	_money_label.text = _format_money(_displayed_money)

# Puts a space every 3 digits to read it easily, like 100 000 €
func _format_money(value: int) -> String:
	var digits: String = str(abs(value))
	var formatted: String = ""
	var count: int = 0
	for i in range(digits.length() - 1, -1, -1):
		if count > 0 and count % 3 == 0:
			formatted = " " + formatted
		formatted = digits[i] + formatted
		count += 1
	if value < 0:
		formatted = "-" + formatted
	return formatted + " €"

func _show_notification(message : String) -> void:
	_notification_label.text = message
	_notification_label.visible = true
	_notification_timer.start(5)
	
func _on_notification_timeout() -> void:
	_notification_label.visible = false
