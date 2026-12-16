# Screen of the school days: every morning and every evening, the player picks one choice
# Sometimes an "Imprévu" (an event of daily life) comes first, before the choices of the moment
# The screen stays open the whole week: the cards change in place from one moment to the next
extends Control
class_name EventUI

#fenetre principale
@onready var title_label: Label = %TitleLabel
@onready var description_rich_text_label: RichTextLabel = %DescriptionRichTextLabel
# Cards of the choices, on one or two rows
@onready var choice_container: HFlowContainer = %ChoiceFlowContainer
@onready var background_texture_rect: TextureRect = %BackgroundTextureRect
# Blue veil over the background, visible in the evening
@onready var night_tint_color_rect: ColorRect = %NightTintColorRect
@onready var title_panel: PanelContainer = $MainVBoxContainer/TitlePanel
@onready var description_panel: PanelContainer = $MainVBoxContainer/DescriptionPanel


#fenetre avec toute les infos sur le choix (description, state et objet prérequis)
@onready var full_info_choice_label: Label = %FullInfoChoiceLabel
# Price of the choice on the paper page: free, a cost or a gain
@onready var full_info_price_label: Label = %FullInfoPriceLabel
# Title "Prix" and the space above it, hidden when the choice is free
@onready var price_title_label: Label = %PriceLabel
@onready var price_spacer: Control = %PriceSpacer
@onready var full_info_choice_texture_rect: TextureRect = %FullInfoChoiceTextureRect
@onready var full_info_description_rich_text_label: RichTextLabel = %FullInfoDescriptionRichTextLabel
@onready var full_info_money_label: Label = %FullInfoMoneyLabel
# School results and mood with their stats, what the choice changes blinks
@onready var full_info_scores_panel: ScoresPanel = %FullInfoScoresPanel
@onready var full_info_item_texture_rect: TextureRect = %FullInfoItemTextureRect
# Paper page on the left of the window, smaller when the choice needs no item
@onready var left_page_panel: PanelContainer = %LeftPagePanel
# Photo frame around the item picture
@onready var full_info_item_frame: PanelContainer = %FullInfoItemFrame
@onready var full_info_item_name_label: Label = %FullInfoItemNameLabel
# Title "Objet requis", the item and the spaces around them, only shown when the choice needs an item
@onready var item_nodes: Array[Control] = [%ItemSpacer, %ItemLabel, %ItemPictureSpacer, %ItemVBoxContainer]
# Category written under the name of the choice, created in the code
var full_info_category_label: Label
@onready var full_info_choice_color_rect: ColorRect = %FullInfoChoiceColorRect
@onready var cancel_button: Button = %CancelButton
@onready var confir_button: Button = %ConfirButton

# Paper tags at the top of the screen with the week and the money
@onready var week_label: Label = %WeekLabel
@onready var money_tag: MoneyTag = %MoneyTag
# Deadline of the residence permit, under the money tag, only for the characters who must renew it
@onready var situation_tag: SituationTag = %SituationTag
# Frieze with the days of the week at the top of the screen
@onready var week_frieze: WeekFrieze = %WeekFrieze
# Animation "Semaine X" played before the first choice of the week
@onready var screen_intro: ScreenIntro = %ScreenIntro

var selected_choice: Choice = null
# True while an "Imprévu" is shown, false while the choices of the moment are shown
var is_showing_imprevu: bool = false
# True while the cards change, the player cannot click during this time
var is_changing: bool = false
# Paper tag "Imprévu !" shown over the title, created in the code
var imprevu_tag: Label

# Colors of the money in the dark block: green for a gain, red for a loss
const GAIN_COLOR: Color = Color(0.3, 0.85, 0.4)
const LOSS_COLOR: Color = Color(1, 0.35, 0.35)
const NEUTRAL_COLOR: Color = Color(1, 1, 1)
# Two papers for the left page: a tall one with room for the item picture, and a short one without it
const LEFT_PAGE_PAPER: Texture2D = preload("res://assets/ui/menu/event_popup_left.png")
const LEFT_PAGE_SMALL_PAPER: Texture2D = preload("res://assets/ui/menu/event_popup_left_small.png")
const LEFT_PAGE_HEIGHT: float = 700.0
const LEFT_PAGE_SMALL_HEIGHT: float = 500.0
# Colors of the price on the paper page, darker so they can be read on the paper
const PAPER_INK_COLOR: Color = Color(0.11, 0.14, 0.3)
const PAPER_GAIN_COLOR: Color = Color(0.2, 0.55, 0.25)
const PAPER_COST_COLOR: Color = Color(0.75, 0.2, 0.2)
# Red pen of the "Imprévu !" tag
const IMPREVU_INK_COLOR: Color = Color(0.72, 0.13, 0.13)
# Duration of one way of the money blinking, the same as the stats
const MONEY_BLINK_DURATION: float = 0.5
# Size of a card and space between two cards, used to cut the cards in rows
const CARD_WIDTH: float = 360.0
const CARD_GAP: float = 24.0
const MAX_CARDS_PER_ROW: int = 4
# Yellow of the word "Pourquoi" in the window of the choice details, the same as the tips of the briefing
const WHY_COLOR: String = "#ffd966"
# Red of the absence warning in the window of the choice details
const ABSENCE_COLOR: String = "#ff7a7a"
# Light blue of the effect on the next Friday test
const TEST_COLOR: String = "#8fd3ff"
# Short blank line between the paragraphs of the choice window, so long texts fit on screen.
const PARAGRAPH_GAP: String = "\n[font_size=10] [/font_size]\n"

# Times of the animations of the cards and of the title, in seconds
const CARD_DEAL_TIME: float = 0.35
const CARD_DEAL_DELAY: float = 0.08
const CARD_LEAVE_TIME: float = 0.22
const CARD_TRAVEL: float = 160.0
# Biggest angle of a card when it is dealt, in radians
const CARD_MAX_ANGLE: float = 0.08
const TITLE_FLIP_TIME: float = 0.16
# Time of the change between the day and the night colors
const NIGHT_TINT_TIME: float = 0.6

# Blinking of the money, kept to stop it when the window closes
var money_tween: Tween

#Constante qui contient la scène choice
const CHOICE_SCENE: PackedScene = preload("res://ui/event/choice.tscn")


func _ready() -> void:
	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)

	# When the mouse goes on a button it gets highlighted, and when it leaves it is not anymore
	cancel_button.mouse_entered.connect(cancel_button.grab_focus)
	cancel_button.mouse_exited.connect(cancel_button.release_focus)
	confir_button.mouse_entered.connect(confir_button.grab_focus)
	confir_button.mouse_exited.connect(confir_button.release_focus)

	full_info_choice_color_rect.visible = false
	_make_imprevu_tag()

	# When the scene is started alone for a test, there is no game yet, so we create one
	if GameManager.stats.is_empty():
		GameManager.selected_character = load("res://data/character/character1.tres")
		GameManager.stats = GameManager.make_start_stats(GameManager.selected_character)
	if not GameManager.is_week_started:
		GameManager.start_week()

	if GameManager.is_game_over:
		return

	# The evening veil is already there if the screen opens in the evening
	night_tint_color_rect.modulate.a = 1.0 if GameManager.current_slot == GameManager.DaySlot.EVENING else 0.0
	_update_header()
	_show_current_step()

	# Before the first choice of the week, we show "Semaine X" then the screen appears
	if GameManager.get_slot_index() == 0:
		var nodes_to_reveal: Array[Control] = [title_panel, description_panel, choice_container, $ScoresButton]
		screen_intro.play("Semaine " + str(GameManager.current_week), nodes_to_reveal)
		await screen_intro.finished
	else:
		_deal_cards()
	_show_imprevu_tag(is_showing_imprevu, true)


# Writes the week, the moment of the day and the money at the top of the screen
func _update_header() -> void:
	week_label.text = GameManager.get_week_text() + "\n" + GameManager.get_slot_title()
	var moment: String = "matin" if GameManager.current_slot == GameManager.DaySlot.MORNING else "soir"
	# The current day is highlighted in the frieze, the days before it are finished
	week_frieze.show_week([GameManager.current_day], GameManager.current_day, moment)
	# The money is green, orange or red depending on how much the player has
	money_tag.show_money(GameManager.money)
	situation_tag.show_situation()
	situation_tag.place_under(money_tag)


# Shows the "Imprévu" of this moment if there is one, otherwise the choices of the moment
func _show_current_step() -> void:
	is_showing_imprevu = false
	if GameManager.has_imprevu_now():
		var event: Event = GameManager.pick_event()
		if event != null:
			is_showing_imprevu = true
			_fill(event.get_title(), event.get_description(), event.get_choices())
		else:
			# No event could be found, so the "Imprévu" is skipped
			GameManager.complete_imprevu()

	if not is_showing_imprevu:
		# The moments of the day only have a title: the cards need all the room
		_fill(GameManager.get_slot_title(), "", GameManager.get_slot_choices())


# Writes the title and the text, and creates one card for each choice
func _fill(title: String, description: String, choices: Array[Choice]) -> void:
	title_label.text = title
	description_rich_text_label.text = description
	description_panel.visible = description != ""
	# The cards are cut in rows of the same length: 5 cards make a row of 3 and a row of 2
	var row_count: int = ceili(choices.size() / float(MAX_CARDS_PER_ROW))
	var cards_per_row: int = ceili(choices.size() / float(maxi(row_count, 1)))
	choice_container.custom_minimum_size.x = cards_per_row * CARD_WIDTH + (cards_per_row - 1) * CARD_GAP
	for child in choice_container.get_children():
		choice_container.remove_child(child)
		child.queue_free()
	for choice: Choice in choices:
		var choice_ui: ChoiceUI = CHOICE_SCENE.instantiate()
		choice_container.add_child(choice_ui)
		choice_ui.setup(choice)
		choice_ui.clicked.connect(full_info_choice_setup)


# The cards are dealt one after the other: they come from below, a bit turned, and land in their place
func _deal_cards() -> void:
	is_changing = true
	var cards: Array[Node] = choice_container.get_children()
	for card: Control in cards:
		card.modulate.a = 0.0
	# We wait one frame so the container has placed the cards
	await get_tree().process_frame
	var tween: Tween = create_tween().set_parallel(true)
	for index in range(cards.size()):
		var card: Control = cards[index]
		var target_y: float = card.position.y
		var delay: float = index * CARD_DEAL_DELAY
		card.pivot_offset = card.size / 2
		card.position.y = target_y + CARD_TRAVEL
		card.rotation = randf_range(-CARD_MAX_ANGLE, CARD_MAX_ANGLE)
		tween.tween_property(card, "modulate:a", 1.0, CARD_DEAL_TIME * 0.6).set_delay(delay)
		tween.tween_property(card, "position:y", target_y, CARD_DEAL_TIME).set_delay(delay).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		tween.tween_property(card, "rotation", 0.0, CARD_DEAL_TIME).set_delay(delay).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	if cards.is_empty():
		tween.kill()
	else:
		await tween.finished
	is_changing = false


# The cards fall down and disappear, before new ones are dealt
func _remove_cards() -> void:
	var cards: Array[Node] = choice_container.get_children()
	if cards.is_empty():
		return
	var tween: Tween = create_tween().set_parallel(true)
	for index in range(cards.size()):
		var card: Control = cards[index]
		var delay: float = index * CARD_DEAL_DELAY * 0.5
		tween.tween_property(card, "position:y", card.position.y + CARD_TRAVEL, CARD_LEAVE_TIME).set_delay(delay).set_ease(Tween.EASE_IN)
		tween.tween_property(card, "modulate:a", 0.0, CARD_LEAVE_TIME).set_delay(delay)
	await tween.finished


# Goes to the next step of the week: the choices after an "Imprévu", or the next moment of the day
func _go_to_next_step(is_new_moment: bool) -> void:
	is_changing = true
	await _remove_cards()

	if is_new_moment:
		# The title and the text turn like a sheet of paper, and the sky changes between day and night
		var is_evening: bool = GameManager.current_slot == GameManager.DaySlot.EVENING
		var tint: Tween = create_tween()
		tint.tween_property(night_tint_color_rect, "modulate:a", 1.0 if is_evening else 0.0, NIGHT_TINT_TIME)
		imprevu_tag.visible = false
		await _flip_papers(true)
		_update_header()
		_show_current_step()
		await _flip_papers(false)
		_show_imprevu_tag(is_showing_imprevu, true)
		_deal_cards()
	else:
		_show_current_step()
		_show_imprevu_tag(is_showing_imprevu, true)
		_deal_cards()


# Folds (is_closing) or unfolds the title and the text, like a sheet of paper that is turned
func _flip_papers(is_closing: bool) -> void:
	var tween: Tween = create_tween().set_parallel(true)
	for panel: Control in [title_panel, description_panel]:
		panel.pivot_offset = panel.size / 2
		if is_closing:
			tween.tween_property(panel, "scale:y", 0.0, TITLE_FLIP_TIME).set_ease(Tween.EASE_IN)
		else:
			tween.tween_property(panel, "scale:y", 1.0, TITLE_FLIP_TIME * 1.5).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await tween.finished


# Creates the paper tag "Imprévu !" written in red pen on a highlighter stroke
func _make_imprevu_tag() -> void:
	imprevu_tag = Label.new()
	imprevu_tag.text = "Imprévu !"
	imprevu_tag.add_theme_font_size_override("font_size", 40)
	imprevu_tag.add_theme_color_override("font_color", IMPREVU_INK_COLOR)
	imprevu_tag.add_theme_stylebox_override("normal", create_highlight_box())
	imprevu_tag.mouse_filter = Control.MOUSE_FILTER_IGNORE
	imprevu_tag.visible = false
	add_child(imprevu_tag)
	# The tag must stay under the window of the choice details and the intro
	move_child(imprevu_tag, full_info_choice_color_rect.get_index())


# Shows or hides the "Imprévu !" tag on the top left corner of the title, it lands with a small bounce
func _show_imprevu_tag(is_tag_shown: bool, animate: bool) -> void:
	imprevu_tag.visible = is_tag_shown
	if not is_tag_shown:
		return
	await get_tree().process_frame
	imprevu_tag.reset_size()
	imprevu_tag.position = title_panel.global_position + Vector2(-60, -imprevu_tag.size.y * 0.6)
	imprevu_tag.pivot_offset = imprevu_tag.size / 2
	imprevu_tag.rotation = -0.1
	if animate:
		imprevu_tag.scale = Vector2(1.8, 1.8)
		imprevu_tag.modulate.a = 0.0
		var tween: Tween = create_tween().set_parallel(true)
		tween.tween_property(imprevu_tag, "scale", Vector2.ONE, 0.3).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		tween.tween_property(imprevu_tag, "modulate:a", 1.0, 0.15)


#Fonction connecté au signal clicked des choices qui permet de faire apparaitre la fenêtre full info choice avec les bonnes info évidement
func full_info_choice_setup(choice : Choice) -> void :
	if is_changing:
		return
	selected_choice = choice
	full_info_choice_label.text = choice.get_choice_name()
	# The name of the choice gets a highlighter stroke behind it, in the chosen color
	full_info_choice_label.add_theme_stylebox_override("normal", create_highlight_box())
	show_price(choice.get_money_impact())
	full_info_choice_texture_rect.texture = choice.get_image()
	# The description, then the sentence that explains why the choice has these effects
	var text: String = choice.get_description()
	# In the morning, every choice of the day that is not a class is an absence: the attendance goes down
	if not is_showing_imprevu and GameManager.is_absence(choice):
		text += PARAGRAPH_GAP + "[color=%s]Absence en cours :[/color] ce choix compte comme un cours séché, ton assiduité baisse." % ABSENCE_COLOR
		text += _get_scholarship_absence_text()
	if choice.get_explanation() != "":
		text += PARAGRAPH_GAP + "[color=%s]Pourquoi :[/color] %s" % [WHY_COLOR, choice.get_explanation()]
	text += _get_item_text(choice)
	text += _get_test_text(choice)
	full_info_description_rich_text_label.bbcode_enabled = true
	full_info_description_rich_text_label.text = text
	show_money(choice.get_money_impact())
	# We show the stats of the player, then what this choice changes blinks
	full_info_scores_panel.set_values(GameManager.stats)
	full_info_scores_panel.show_preview(GameManager.get_choice_effects(choice, not is_showing_imprevu), 1)
	_show_full_info_category(choice.get_category())
	var has_item: bool = choice.get_required_item() != null
	for node: Control in item_nodes:
		node.visible = has_item
	if has_item:
		full_info_item_name_label.text = choice.get_required_item().get_item_name()
		full_info_item_texture_rect.texture = choice.get_required_item().get_texture()
		set_left_page(LEFT_PAGE_PAPER, LEFT_PAGE_HEIGHT)
	else:
		# No required item: the small paper is enough
		set_left_page(LEFT_PAGE_SMALL_PAPER, LEFT_PAGE_SMALL_HEIGHT)
	full_info_choice_color_rect.visible = true


# Line that says how the choice changes the chance to get 10/20 at the next Friday test,
# empty when the choice does not change any school stat
func _get_test_text(choice: Choice) -> String:
	# After the last test of the semester, there is no next test to talk about
	if GameManager.is_test_done_this_week and GameManager.current_week >= GameManager.SEMESTER_DURATION_WEEKS:
		return ""
	var effects: Array[StatModifier] = GameManager.get_choice_effects(choice, not is_showing_imprevu)
	# The line is shown as soon as the school level changes, even when the percentage stays the same,
	# for example at 100 % for a character who starts with high school stats
	var level_before: float = FridayTest.get_level(GameManager.stats)
	var level_after: float = FridayTest.get_level(GameManager.get_stats_after(effects))
	if is_equal_approx(level_before, level_after):
		return ""
	var before: String = FridayTest.format_chance(FridayTest.get_current_chance())
	var after: String = FridayTest.format_chance(FridayTest.get_chance_after(effects))
	var test_name: String = "Contrôle de vendredi"
	if GameManager.is_test_done_this_week:
		test_name = "Contrôle de la semaine prochaine"
	elif GameManager.current_day == GameManager.TEST_DAY:
		test_name = "Contrôle de cet après-midi"
	return PARAGRAPH_GAP + "[color=%s]%s :[/color] chance d'avoir la moyenne %s → %s" % [TEST_COLOR, test_name, before, after]


# Writes the category under the name of the choice, in the color of the category
func _show_full_info_category(category: ChoiceCategory.Type) -> void:
	if full_info_category_label == null:
		full_info_category_label = Label.new()
		full_info_category_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		full_info_category_label.add_theme_font_size_override("font_size", 24)
		full_info_choice_label.add_sibling(full_info_category_label)
	full_info_category_label.visible = category != ChoiceCategory.Type.NONE
	full_info_category_label.text = ChoiceCategory.display_name(category).to_upper()
	full_info_category_label.add_theme_color_override("font_color", ChoiceCategory.get_color(category))


# Puts the paper of the right size on the left page, so there is no empty paper at the top and the bottom
func set_left_page(paper: Texture2D, height: float) -> void:
	var page_box: StyleBoxTexture = left_page_panel.get_theme_stylebox("panel")
	page_box.texture = paper
	left_page_panel.custom_minimum_size.y = height


# Writes the price of the choice on the paper page: a cost in red or a gain in green
# Nothing is written when the choice is free
func show_price(amount: int) -> void:
	var has_price: bool = amount != 0
	price_title_label.visible = has_price
	price_spacer.visible = has_price
	full_info_price_label.visible = has_price
	if amount < 0:
		full_info_price_label.text = "Coût : " + str(-amount) + " €"
		full_info_price_label.add_theme_color_override("font_color", PAPER_COST_COLOR)
	elif amount > 0:
		full_info_price_label.text = "Gain : " + str(amount) + " €"
		full_info_price_label.add_theme_color_override("font_color", PAPER_GAIN_COLOR)


# Creates the highlighter stroke shown behind the name of the choice, like the titles of the credits
func create_highlight_box() -> StyleBoxTexture:
	var box: StyleBoxTexture = StyleBoxTexture.new()
	box.texture = Highlighter.get_image("credits_highlight.png")

	# The margins keep the ends of the stroke from being stretched
	box.texture_margin_left = 48
	box.texture_margin_right = 64

	# Space between the stroke and the text
	box.content_margin_left = 24
	box.content_margin_right = 32
	box.content_margin_top = 14
	box.content_margin_bottom = 20
	return box


# Shows the money now and after the choice: green for a gain, red for a loss
# Like the stats, the new value blinks
func show_money(amount: int) -> void:
	stop_money_blink()
	var current: int = GameManager.money
	if amount == 0:
		full_info_money_label.text = str(current) + " € (aucun changement)"
		full_info_money_label.add_theme_color_override("font_color", NEUTRAL_COLOR)
		return

	full_info_money_label.text = str(current) + " € → " + str(current + amount) + " €"
	if amount > 0:
		full_info_money_label.add_theme_color_override("font_color", GAIN_COLOR)
	else:
		full_info_money_label.add_theme_color_override("font_color", LOSS_COLOR)

	# modulate:a = opacity of the label, it goes from 1 to 0.2 then back to 1, in a loop
	money_tween = create_tween().set_loops()
	money_tween.tween_property(full_info_money_label, "modulate:a", 0.2, MONEY_BLINK_DURATION)
	money_tween.tween_property(full_info_money_label, "modulate:a", 1.0, MONEY_BLINK_DURATION)


# Stops the money blinking and makes the label fully visible again
func stop_money_blink() -> void:
	if money_tween:
		money_tween.kill()
	full_info_money_label.modulate.a = 1.0


# Closes the window of the choice details
func close_full_info() -> void:
	# We stop the blinking of the stats and the money while the window is closed
	full_info_scores_panel.clear_preview()
	stop_money_blink()
	full_info_choice_color_rect.visible = false


func _on_cancel_button_pressed() -> void:
	AudioManager.play_click()
	close_full_info()


func _on_confir_button_pressed() -> void:
	AudioManager.play_click()
	if selected_choice == null or is_changing:
		return

	# An unavailable choice cannot be opened, but we check again in case the situation changed
	if not selected_choice.is_available():
		return

	var choice: Choice = selected_choice
	GameManager.apply_money_change(choice.get_money_impact())
	# A used up item leaves the inventory, the other items are kept
	if choice.get_required_item() != null and choice.is_item_used_up():
		GameManager.use_item(choice.get_required_item())
	for modifier: StatModifier in GameManager.get_choice_effects(choice, not is_showing_imprevu):
		GameManager.apply_stat_modifier(modifier)
	# The choices of the day are counted: classes followed or skipped, work, leisure...
	if not is_showing_imprevu:
		GameManager.record_day_choice(choice)
	selected_choice = null
	close_full_info()

	if GameManager.is_game_over:
		return
	money_tag.show_money(GameManager.money)
	# The absences and the steps of the residence permit may have changed
	situation_tag.show_situation()

	if is_showing_imprevu:
		# After the "Imprévu", the player still makes the choice of this moment
		GameManager.complete_imprevu()
		_go_to_next_step(false)
	elif GameManager.complete_slot():
		# The next moment of the week: the evening, or the morning of the next day
		_go_to_next_step(true)


# Says if the item of the choice is kept or used up, empty for a choice without an item
func _get_item_text(choice: Choice) -> String:
	var item: Item = choice.get_required_item()
	if item == null:
		return ""
	if choice.is_item_used_up():
		var left: int = int(GameManager.inventory.get(item, 0)) - 1
		return PARAGRAPH_GAP + "[color=%s]Objet utilisé :[/color] %s (il t'en restera %d)." % [WHY_COLOR, item.get_item_name(), left]
	return PARAGRAPH_GAP + "[color=%s]Objet :[/color] %s te sert, tu le gardes." % [WHY_COLOR, item.get_item_name()]


# For a CROUS grant, says how many absences this choice would make, and warns when it would suspend the grant
func _get_scholarship_absence_text() -> String:
	if not GameManager.has_crous_scholarship() or GameManager.is_scholarship_suspended:
		return ""
	var absences: int = GameManager.classes_skipped_this_semester + 1
	if absences >= GameManager.CROUS_MAX_ABSENCES:
		return " [color=%s]Ce serait ton %de cours séché ce semestre : ta bourse CROUS serait suspendue jusqu'à la fin du semestre.[/color]" % [ABSENCE_COLOR, absences]
	return " Ce serait ton %s cours séché ce semestre : au %de, ta bourse CROUS est suspendue." % [
		"1er" if absences == 1 else "%de" % absences, GameManager.CROUS_MAX_ABSENCES]
