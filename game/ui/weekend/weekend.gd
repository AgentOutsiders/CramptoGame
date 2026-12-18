# Week-end screen: the player is in their room and clicks on an object to choose what to do
# The bed, the jacket and the books are activities that end the week-end
# The computer opens the shop and the board shows the results, they do not end the week-end
# When the mouse is on an object, a small dark card next to it says what it does
extends Control

const SHOP_PATH: String = "res://ui/shop/shop.tscn"

# Colors of the texts on the dark card, and the colors of what is won or lost
const TEXT_COLOR: Color = Color.WHITE
const SOFT_TEXT_COLOR: Color = Color(0.7, 0.75, 0.85)
const GAIN_COLOR: Color = Color(0.3, 0.85, 0.4)
const LOSS_COLOR: Color = Color(1, 0.45, 0.45)
# Space between an object and its card, and the limits of the card on the screen
const CARD_GAP: float = 24.0
const CARD_TOP_LIMIT: float = 180.0
const CARD_BOTTOM_MARGIN: float = 20.0

@onready var _week_tag: PanelContainer = %WeekTag
@onready var _week_label: Label = %WeekLabel
@onready var _money_tag: MoneyTag = %MoneyTag
# Deadline of the residence permit and state of the grant, only for the characters who have these rules
# In the room it goes under the week tag, so it does not hide the board of the results
@onready var _situation_tag: SituationTag = %SituationTag
@onready var _week_frieze: WeekFrieze = %WeekFrieze

@onready var _bed_hotspot: RoomHotspot = %BedHotspot
@onready var _jacket_hotspot: RoomHotspot = %JacketHotspot
@onready var _books_hotspot: RoomHotspot = %BooksHotspot
@onready var _computer_hotspot: RoomHotspot = %ComputerHotspot
@onready var _board_hotspot: RoomHotspot = %BoardHotspot

# Card shown next to the object under the mouse, and the box where its lines are written
@onready var _activity_card: PanelContainer = %ActivityCard
@onready var _card_box: VBoxContainer = %CardVBoxContainer
# Hidden button of the other screens, used to open the results window from the board
@onready var _scores_button: ScoresButton = %ScoresButton
# Animation "Week-end" played when the week-end starts
@onready var _screen_intro: ScreenIntro = %ScreenIntro

# Effects of each activity on the stats
var _study_modifiers: Array[StatModifier] = []
var _socialize_modifiers: Array[StatModifier] = []
var _rest_modifiers: Array[StatModifier] = []
# Object whose card is shown, used to place the card again when its size changes
var _card_hotspot: RoomHotspot = null


func _ready() -> void:
	# We create the effects of each activity
	# Each activity also costs a little, so the player has to balance them
	# Studying at the week-end gives less than a revision during the week: no methodology
	_study_modifiers = [StatModifier.create(StatType.Type.KNOWLEDGE, 2), StatModifier.create(StatType.Type.LEISURE, -2)]
	_socialize_modifiers = [StatModifier.create(StatType.Type.SOCIAL_LIFE, 5), StatModifier.create(StatType.Type.LEISURE, 2), StatModifier.create(StatType.Type.SLEEP, 0, -0.03)]
	_rest_modifiers = [StatModifier.create(StatType.Type.SLEEP, 0, 0.05), StatModifier.create(StatType.Type.LEISURE, 1)]

	# We show the week and the money of the player
	_week_label.text = GameManager.get_week_text() + "\nWeek-end"
	# The money is green, orange or red depending on how much the player has
	_money_tag.show_money(GameManager.money)
	_situation_tag.show_situation()
	_situation_tag.place_under(_week_tag)
	# Saturday and Sunday are highlighted in the frieze, the five school days are finished
	_week_frieze.show_week([5, 6], GameManager.SCHOOL_DAYS_PER_WEEK)

	# When the mouse goes on an object, its card shows what it does
	# bind gives the object and the text of its card to the function when it is called
	_books_hotspot.mouse_entered.connect(_show_activity_card.bind(_books_hotspot, "Réviser", _study_modifiers))
	_jacket_hotspot.mouse_entered.connect(_show_activity_card.bind(_jacket_hotspot, "Sortir", _socialize_modifiers))
	_bed_hotspot.mouse_entered.connect(_show_activity_card.bind(_bed_hotspot, "Se reposer", _rest_modifiers))
	_computer_hotspot.mouse_entered.connect(_show_info_card.bind(_computer_hotspot, "Boutique", "Acheter des objets qui t'aident pour tes stats."))
	_board_hotspot.mouse_entered.connect(_show_info_card.bind(_board_hotspot, "Mes résultats", "Voir ta scolarité, ton moral et toutes tes stats."))
	# When the lines of the card change size, the card takes their new size
	_activity_card.minimum_size_changed.connect(_fit_card)
	# When the mouse leaves an object, its card is hidden
	for hotspot in [_books_hotspot, _jacket_hotspot, _bed_hotspot, _computer_hotspot, _board_hotspot]:
		hotspot.mouse_exited.connect(_hide_card)

	# When an object is clicked, we call its function written below
	_books_hotspot.pressed.connect(_on_activity_pressed.bind(_study_modifiers))
	_jacket_hotspot.pressed.connect(_on_activity_pressed.bind(_socialize_modifiers))
	_bed_hotspot.pressed.connect(_on_activity_pressed.bind(_rest_modifiers))
	_computer_hotspot.pressed.connect(_on_shop_pressed)
	_board_hotspot.pressed.connect(_on_board_pressed)

	# When the week-end starts, we show "Week-end" then the objects of the room appear
	# We don't show it again when the player comes back from the shop
	if GameManager.show_weekend_intro:
		GameManager.show_weekend_intro = false
		var nodes_to_reveal: Array[Control] = [$RoomControl]
		_screen_intro.play("Week-end", nodes_to_reveal)


# Card of an activity: what each stat wins or loses, then the mood and the school score now and at the start of next week
func _show_activity_card(hotspot: RoomHotspot, title: String, modifiers: Array[StatModifier]) -> void:
	_clear_card()
	_card_box.add_child(_make_label(title, 28, TEXT_COLOR))

	# One line for each stat changed by the activity, green when it goes up and red when it goes down
	for modifier in modifiers:
		var type: StatType.Type = modifier.get_stat_type()
		var change: float = modifier.get_flat_bonus()
		var text: String = "%+d" % change
		if StatType.is_multiplier(type):
			change = modifier.get_multiplier_bonus()
			text = ("%+.2f" % change).replace(".", ",")
		var color: Color = GAIN_COLOR if change >= 0 else LOSS_COLOR
		_card_box.add_child(_make_row(StatType.display_name(type), text, color))

	_card_box.add_child(_make_line())

	# The scores are shown as they will be on Monday: after the activity, then after the weekly decay
	# For example, the knowledge that is not revised goes down, so the school score can go down after an outing
	# In the last week the game ends right after the activity, so there is no decay
	var when_text: String = "Après l'activité :" if GameManager.is_last_week() else "Au début de la semaine prochaine :"
	_card_box.add_child(_make_label(when_text, 18, SOFT_TEXT_COLOR))
	var before: Dictionary = GameManager.stats
	var after: Dictionary = GameManager.get_stats_next_week(modifiers)
	_add_score_row("Moral", GameManager.compute_well_being_score(before), GameManager.compute_well_being_score(after), GameManager.DEPRESSION_THRESHOLD)
	# The school score is checked at the test on Friday, so the player still has the whole week to raise it
	# It stays white even under the minimum, unlike the mood that is checked on Monday
	if GameManager.current_week < GameManager.SEMESTER_DURATION_WEEKS:
		var score_text: String = FridayTest.format_score(FridayTest.get_score(before)) + " → " + FridayTest.format_score(FridayTest.get_score(after))
		_card_box.add_child(_make_row("Scolarité", score_text, TEXT_COLOR))

	# The player must know that this choice ends the week-end
	_card_box.add_child(_make_label("Termine le week-end", 18, SOFT_TEXT_COLOR))
	_place_card(hotspot)


# Card of an object that is not an activity: a title and a short text
func _show_info_card(hotspot: RoomHotspot, title: String, text: String) -> void:
	_clear_card()
	_card_box.add_child(_make_label(title, 28, TEXT_COLOR))
	var label: Label = _make_label(text, 20, TEXT_COLOR)
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.custom_minimum_size.x = 300
	_card_box.add_child(label)
	_card_box.add_child(_make_label("Ne termine pas le week-end", 18, SOFT_TEXT_COLOR))
	_place_card(hotspot)


# Line "Moral   50 → 53", the new value is red when it is under the minimum
func _add_score_row(title: String, before: float, after: float, limit: float) -> void:
	var color: Color = TEXT_COLOR
	if after < limit:
		color = LOSS_COLOR
	_card_box.add_child(_make_row(title, "%d → %d" % [before, after], color))


# Removes the lines of the old card
# They are taken out of the card at once: with queue_free alone they would stay until the end of the frame,
# and the card would measure them with the new lines, leaving a big empty space when the mouse moves fast
func _clear_card() -> void:
	for child in _card_box.get_children():
		_card_box.remove_child(child)
		child.queue_free()


# Shows the card next to the object
func _place_card(hotspot: RoomHotspot) -> void:
	_card_hotspot = hotspot
	_activity_card.visible = true
	_fit_card()


# Gives the card the size of its lines, then puts it on the left of the object when the object is on the right of the screen, and the other way
# Also called each time the lines change size, for example when a long text finds its width, so no empty space stays in the card
func _fit_card() -> void:
	if _card_hotspot == null or not _activity_card.visible:
		return
	_activity_card.reset_size()
	var card_size: Vector2 = _activity_card.size
	var object_rect: Rect2 = _card_hotspot.get_global_rect()
	var x: float = object_rect.end.x + CARD_GAP
	if object_rect.get_center().x > size.x / 2.0:
		x = object_rect.position.x - card_size.x - CARD_GAP
	var y: float = object_rect.get_center().y - card_size.y / 2.0
	y = clampf(y, CARD_TOP_LIMIT, size.y - card_size.y - CARD_BOTTOM_MARGIN)
	_activity_card.position = Vector2(x, y)


func _hide_card() -> void:
	_activity_card.visible = false


# Label written on the card
func _make_label(text: String, font_size: int, color: Color) -> Label:
	var label: Label = Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	return label


# Row with a name on the left and a value on the right
func _make_row(text: String, value: String, color: Color) -> HBoxContainer:
	var row: HBoxContainer = HBoxContainer.new()
	var name_label: Label = _make_label(text, 20, TEXT_COLOR)
	name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(name_label)
	row.add_child(_make_label(value, 20, color))
	return row


# Thin light line between the stats and the scores
func _make_line() -> ColorRect:
	var line: ColorRect = ColorRect.new()
	line.color = Color(TEXT_COLOR, 0.3)
	line.custom_minimum_size.y = 2
	return line


func _on_shop_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(SHOP_PATH)


# The board opens the same results window as the button of the other screens
func _on_board_pressed() -> void:
	AudioManager.play_click()
	_hide_card()
	_scores_button.open_window()


# Applies the effects of the chosen activity, then starts the next week
func _on_activity_pressed(modifiers: Array[StatModifier]) -> void:
	AudioManager.play_click()
	for modifier in modifiers:
		GameManager.apply_stat_modifier(modifier)
	if not GameManager.is_game_over:
		GameManager.start_next_week()
