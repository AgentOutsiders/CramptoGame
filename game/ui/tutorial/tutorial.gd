# Tutorial shown after the briefing: a few pages with a picture of the game and a short text
# The player can skip it at any moment, the game starts after the last page
extends Control

const BRIEFING_PATH: String = "res://ui/briefing/briefing.tscn"
const IMAGES_PATH: String = "res://assets/ui/tutorial/"
# Size of the pictures and width of the texts next to them
const IMAGE_SIZE: Vector2 = Vector2(880, 495)
const TEXT_WIDTH: float = 440.0
# Yellow of the important words, the same as the tips of the briefing
const KEY_COLOR: String = "#ffd966"
const TITLE_COLOR: Color = Color.WHITE
const TEXT_COLOR: Color = Color(0.78, 0.83, 0.93)

@onready var _pages_container: MarginContainer = %PagesContainer
@onready var _carousel: PageCarousel = %PageCarousel
@onready var _back_button: Button = %BackButton
@onready var _skip_button: Button = %SkipButton


func _ready() -> void:
	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)

	# When the mouse goes on a button it gets highlighted, and when it leaves it is not anymore
	_back_button.mouse_entered.connect(_back_button.grab_focus)
	_back_button.mouse_exited.connect(_back_button.release_focus)
	_skip_button.mouse_entered.connect(_skip_button.grab_focus)
	_skip_button.mouse_exited.connect(_skip_button.release_focus)
	# When the back button is pressed we go back to the briefing, when the other one is pressed the game starts
	_back_button.pressed.connect(_on_back_pressed)
	_skip_button.pressed.connect(_on_skip_pressed)
	# When the page changes, we call _on_page_changed to change the text of the button
	_carousel.page_changed.connect(_on_page_changed)

	# One page for each moment of the game
	var pages: Array[Control] = []
	pages.append(_make_page("day.png", "Tes journées",
		"Chaque jour, tu fais un choix le [color=%s]matin[/color] puis le [color=%s]soir[/color]. Une carte grisée n'est pas disponible : la raison est écrite dessus.\n\n" % [KEY_COLOR, KEY_COLOR]
		+ "En haut : la semaine, le jour et ton porte-monnaie. Le bouton [color=%s]Mes résultats[/color] montre tes stats à tout moment." % KEY_COLOR))
	pages.append(_make_page("details.png", "Regarde avant de choisir",
		"Clique sur une carte pour voir ce qu'elle change : les stats qui bougent deviennent [color=%s]orange[/color] et clignotent.\n\n" % KEY_COLOR
		+ "Clique sur [color=%s]Valider[/color] pour faire ce choix, ou sur [color=%s]Annuler[/color] pour en regarder un autre." % [KEY_COLOR, KEY_COLOR]))
	pages.append(_make_page("imprevu.png", "Les imprévus",
		"%d fois par semaine, un [color=%s]imprévu[/color] arrive avant ton choix : un téléphone cassé, une invitation...\n\n" % [GameManager.IMPREVUS_PER_WEEK, KEY_COLOR]
		+ "À toi de décider comment réagir. Selon ta réponse, tu peux perdre de l'argent, du moral ou de la scolarité."))
	pages.append(_make_page("test.png", "Le contrôle du vendredi",
		"Le vendredi après-midi, tu passes un [color=%s]contrôle[/color] : il faut au moins [color=%s]%d/20[/color] de scolarité, sinon la partie s'arrête.\n\n" % [KEY_COLOR, KEY_COLOR, int(FridayTest.PASS_SCORE)]
		+ "Ta scolarité dépend de tes connaissances, multipliées par ta méthodologie et ton assiduité. Tu as toute la semaine pour la faire monter."))
	pages.append(_make_page("weekend.png", "Le week-end",
		"Le week-end, tu es dans ta chambre : clique sur un objet.\n\n"
		+ "Les livres, le manteau et le lit te font [color=%s]réviser[/color], [color=%s]sortir[/color] ou [color=%s]te reposer[/color], puis le week-end se termine.\n\n" % [KEY_COLOR, KEY_COLOR, KEY_COLOR]
		+ "L'ordinateur ouvre la [color=%s]boutique[/color] : ses objets t'aident toute la partie. Bonne chance !" % KEY_COLOR))
	for page in pages:
		_pages_container.add_child(page)
	_carousel.set_pages(pages)


# Makes a page: the picture on the left, the title and the text on the right
func _make_page(image_name: String, title: String, text: String) -> HBoxContainer:
	var page: HBoxContainer = HBoxContainer.new()
	page.add_theme_constant_override("separation", 40)

	# The picture is in a frame with a light border
	var frame: PanelContainer = PanelContainer.new()
	frame.add_theme_stylebox_override("panel", ScoresPanel.make_box_style())
	frame.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	page.add_child(frame)
	var picture: TextureRect = TextureRect.new()
	picture.texture = load(IMAGES_PATH + image_name)
	picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	picture.custom_minimum_size = IMAGE_SIZE
	frame.add_child(picture)

	# The title and the text, in the middle of the height of the picture
	var text_box: VBoxContainer = VBoxContainer.new()
	text_box.custom_minimum_size.x = TEXT_WIDTH
	text_box.alignment = BoxContainer.ALIGNMENT_CENTER
	text_box.add_theme_constant_override("separation", 24)
	page.add_child(text_box)

	var title_label: Label = Label.new()
	title_label.text = title
	title_label.add_theme_font_size_override("font_size", 32)
	title_label.add_theme_color_override("font_color", TITLE_COLOR)
	title_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	text_box.add_child(title_label)

	var text_label: RichTextLabel = RichTextLabel.new()
	text_label.bbcode_enabled = true
	text_label.fit_content = true
	text_label.scroll_active = false
	text_label.text = text
	text_label.add_theme_font_size_override("normal_font_size", 22)
	text_label.add_theme_color_override("default_color", TEXT_COLOR)
	text_label.add_theme_constant_override("line_separation", 6)
	text_box.add_child(text_label)
	return page


# On the last page, the button says "Jouer" instead of "Passer"
func _on_page_changed(_index: int) -> void:
	if _carousel.is_last_page():
		_skip_button.text = "Jouer"
	else:
		_skip_button.text = "Passer"


# Goes back to the briefing
func _on_back_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(BRIEFING_PATH)


# Starts the game with the chosen character
func _on_skip_pressed() -> void:
	AudioManager.play_click()
	if GameManager.selected_character == null:
		# The scene was started alone for a test, we take the first character
		GameManager.selected_character = load("res://data/character/character1.tres")
	GameManager.start_new_run(GameManager.selected_character, GameManager.selected_mode)
