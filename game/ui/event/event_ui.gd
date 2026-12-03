extends Control
class_name EventUI

#fenetre principale
@onready var title_label: Label = %TitleLabel
@onready var description_rich_text_label: RichTextLabel = %DescriptionRichTextLabel
@onready var choice_container: HBoxContainer = %ChoiceHBoxContainer
@onready var background_texture_rect: TextureRect = %BackgroundTextureRect		#Pas utilisé pour l'instant il faut ajouter le changement de saison (pour faire jolie tout beau) 


#fenetre avec toute les infos sur le choix (description, state et objet prérequis)
@onready var full_info_choice_label: Label = %FullInfoChoiceLabel
# Price of the choice on the paper page: free, a cost or a gain
@onready var full_info_price_label: Label = %FullInfoPriceLabel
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
@onready var full_info_choice_color_rect: ColorRect = %FullInfoChoiceColorRect
@onready var cancel_button: Button = %CancelButton
@onready var confir_button: Button = %ConfirButton

# Paper tags at the top of the screen with the week and the money
@onready var week_label: Label = %WeekLabel
@onready var money_tag: MoneyTag = %MoneyTag
# Frieze with the days of the week at the top of the screen
@onready var week_frieze: WeekFrieze = %WeekFrieze
# Animation "Semaine X" played before the first event of the week
@onready var screen_intro: ScreenIntro = %ScreenIntro

var selected_choice: Choice = null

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
# Duration of one way of the money blinking, the same as the stats
const MONEY_BLINK_DURATION: float = 0.5

# Blinking of the money, kept to stop it when the window closes
var money_tween: Tween

#Constante qui contient la scène choice
const CHOICE_SCENE: PackedScene = preload("res://ui/event/choice.tscn")


#Fonction a lancer au démarrage avec en paramètre une resource Event pour initialisé tout les éléments 
func setup(event : Event) -> void :
	full_info_choice_color_rect.visible = false
	title_label.text = event.get_title()
	description_rich_text_label.text = event.get_description()
	for choice : Choice in event.get_choices():
		var choice_ui : ChoiceUI = CHOICE_SCENE.instantiate()
		choice_container.add_child(choice_ui)
		choice_ui.setup(choice)
		choice_ui.clicked.connect(full_info_choice_setup)

#Fonction connecté au signal clicked des choices qui permet de faire apparaitre la fenêtre full info choice avec les bonnes info évidement
func full_info_choice_setup(choice : Choice) -> void :
	selected_choice = choice
	full_info_choice_label.text = choice.get_choice_name()
	# The name of the choice gets a highlighter stroke behind it, in the chosen color
	full_info_choice_label.add_theme_stylebox_override("normal", create_highlight_box())
	show_price(choice.get_money_impact())
	full_info_choice_texture_rect.texture = choice.get_image()
	full_info_description_rich_text_label.text = choice.get_description()
	show_money(choice.get_money_impact())
	# We show the stats of the player, then what this choice changes blinks
	full_info_scores_panel.set_values(GameManager.stats)
	full_info_scores_panel.show_preview(choice.get_stat_modifiers(), 1)
	if(choice.get_required_item() != null) :
		full_info_item_name_label.text = choice.get_required_item().get_item_name()	
		full_info_item_texture_rect.texture = choice.get_required_item().get_texture()
		full_info_item_frame.visible = true
		set_left_page(LEFT_PAGE_PAPER, LEFT_PAGE_HEIGHT)
	else :
		# No required item: we hide the image and only write the text on two lines
		full_info_item_name_label.text = "Aucun objet\nprérequis"
		full_info_item_frame.visible = false
		set_left_page(LEFT_PAGE_SMALL_PAPER, LEFT_PAGE_SMALL_HEIGHT)
	full_info_choice_color_rect.visible = true
		

# Puts the paper of the right size on the left page, so there is no empty paper at the top and the bottom
func set_left_page(paper: Texture2D, height: float) -> void:
	var page_box: StyleBoxTexture = left_page_panel.get_theme_stylebox("panel")
	page_box.texture = paper
	left_page_panel.custom_minimum_size.y = height


# Writes the price of the choice on the paper page: free, a cost in red or a gain in green
func show_price(amount: int) -> void:
	if amount == 0:
		full_info_price_label.text = "Gratuit"
		full_info_price_label.add_theme_color_override("font_color", PAPER_INK_COLOR)
	elif amount < 0:
		full_info_price_label.text = "Coût : " + str(-amount) + " €"
		full_info_price_label.add_theme_color_override("font_color", PAPER_COST_COLOR)
	else:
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


func _on_cancel_button_pressed() -> void:
	AudioManager.play_click()
	# We stop the blinking of the stats and the money while the window is closed
	full_info_scores_panel.clear_preview()
	stop_money_blink()
	full_info_choice_color_rect.visible = false


func _on_confir_button_pressed() -> void:
	AudioManager.play_click()
	if selected_choice == null:
		return

	var required_item: Item = selected_choice.get_required_item()
	if required_item != null and int(GameManager.inventory.get(required_item, 0)) <= 0:
		full_info_description_rich_text_label.text = "Objet requis manquant : " + required_item.get_item_name()
		return

	GameManager.apply_money_change(selected_choice.get_money_impact())
	for modifier: StatModifier in selected_choice.get_stat_modifiers():
		GameManager.apply_stat_modifier(modifier)

	if not GameManager.is_game_over:
		GameManager.advance_after_event()

#test temporaire à retirer pour la version final
func _ready() -> void:
	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)

	# When the mouse goes on a button it gets highlighted, and when it leaves it is not anymore
	cancel_button.mouse_entered.connect(cancel_button.grab_focus)
	cancel_button.mouse_exited.connect(cancel_button.release_focus)
	confir_button.mouse_entered.connect(confir_button.grab_focus)
	confir_button.mouse_exited.connect(confir_button.release_focus)

	# When the scene is started alone for a test, there is no week yet, so we create one
	if GameManager.event_days.is_empty():
		GameManager.start_week_events()

	# We show the current week, the number of the event and the money
	var event_number: int = GameManager.event_days.size() - GameManager.events_remaining_this_week + 1
	week_label.text = "Semaine " + str(GameManager.current_week) + "\nÉvénement " + str(event_number) + "/" + str(GameManager.event_days.size())
	# The day of the current event is highlighted in the frieze
	week_frieze.show_week([GameManager.get_current_event_day()])
	# The money is green, orange or red depending on how much the player has
	money_tag.show_money(GameManager.money)

	if not GameManager.is_game_over:
		var event_resources: Array[Event] = []
		var event_directory: DirAccess = DirAccess.open("res://data/event")
		if event_directory != null:
			event_directory.list_dir_begin()
			var file_name: String = event_directory.get_next()
			while file_name != "":
				if not event_directory.current_is_dir() and file_name.ends_with(".tres"):
					var event_resource: Resource = load("res://data/event/" + file_name)
					if event_resource is Event:
						event_resources.append(event_resource)
				file_name = event_directory.get_next()
			event_directory.list_dir_end()

		if event_resources.size() > 0:
			event_resources.shuffle()
			setup(event_resources[0])

	# Before the first event of the week, we show "Semaine X" then the event appears
	if event_number == 1:
		var nodes_to_reveal: Array[Control] = [$MainVBoxContainer/TitlePanel, $MainVBoxContainer/DescriptionPanel, choice_container, $ScoresButton]
		screen_intro.play("Semaine " + str(GameManager.current_week), nodes_to_reveal)
