# Character select screen: thumbnails at the bottom grouped by mobility, big animated preview,
# name, mobility, description and scores of the selected character
extends Control

# Paths of the previous and the next screens
const MODE_SELECT_PATH: String = "res://ui/main/mode_select.tscn"
const BRIEFING_PATH: String = "res://ui/briefing/briefing.tscn"

# Times of the animations in seconds
const PREVIEW_FADE_TIME: float = 0.15
const IDLE_FRAME_TIME: float = 0.5
const BLINK_TIME: float = 0.15
const BLINK_DELAY_MIN: float = 2.0
const BLINK_DELAY_MAX: float = 5.0

# Size and look of the thumbnails and the preview
const THUMBNAIL_SIZE: Vector2 = Vector2(168, 168)
const THUMBNAIL_ZOOM: int = 3
const PREVIEW_ZOOM: int = 6

# Number of different paper images for the thumbnails
const THUMBNAIL_COUNT: int = 3

# Numbers of the character files (character1.tres to character6.tres), in the order of the thumbnails
# Linh (6) comes before Diego (5)
const CHARACTER_ORDER: Array[int] = [1, 2, 3, 4, 6, 5]

# Extra space between two groups of thumbnails with a different mobility
const GROUP_GAP: float = 40.0

# Names of the three mobility profiles, in the same order as in CharacterData
const MOBILITY_NAMES: Array[String] = ["Natif", "Mobilité pré-bac", "Mobilité post-bac"]

# Flag shown next to the profile: the European Union, crossed out for the characters from outside the EU
const EU_FLAG: Texture2D = preload("res://assets/ui/flags/eu.png")
const NON_EU_FLAG: Texture2D = preload("res://assets/ui/flags/eu_crossed.png")

# Colors of the thumbnail paper when selected and when hovered
const SELECTED_PAPER_COLOR: Color = Color(0.82, 0.82, 0.82)
const HOVERED_PAPER_COLOR: Color = Color(0.92, 0.92, 0.9)

# Nodes of the scene, found with their unique name thanks to the % sign
@onready var character_preview: TextureRect = %CharacterPreview
@onready var character_name_label: Label = %CharacterNameLabel
@onready var mobility_label: Label = %MobilityLabel
@onready var flag_icon: TextureRect = %FlagIcon
@onready var character_description: Label = %CharacterDescription
@onready var scores_panel: ScoresPanel = %ScoresPanel
@onready var money_label: Label = %MoneyLabel
@onready var thumbnail_row: HBoxContainer = %ThumbnailRow
@onready var back_button: Button = %BackButton
@onready var confirm_button: Button = %ConfirmButton

# All the characters and the one selected right now
var characters: Array[CharacterData] = []
var selected_character: CharacterData = null

# Thumbnail buttons, in the same order as the characters
var thumbnails: Array[Button] = []

# Current animations, kept so we can stop them if a new one starts
var preview_tween: Tween = null

# Frames of the idle animation and timers for the animation and the blink
var idle_frames: Array[AtlasTexture] = []
var idle_time: float = 0.0
var next_blink: float = 0.0


# Called when the scene is loaded
func _ready() -> void:
	load_characters()
	build_thumbnails()

	# When a button is pressed, we call its function written below
	back_button.pressed.connect(_on_back_pressed)
	confirm_button.pressed.connect(_on_confirm_pressed)

	# When the mouse goes on a button it gets highlighted, and when it leaves it is not anymore
	back_button.mouse_entered.connect(back_button.grab_focus)
	back_button.mouse_exited.connect(back_button.release_focus)
	confirm_button.mouse_entered.connect(confirm_button.grab_focus)
	confirm_button.mouse_exited.connect(confirm_button.release_focus)

	# We put the chosen highlighter color on the screen
	Highlighter.apply(self)

	# We select the first character at the start
	if characters.size() > 0:
		select_character(0)


# Called every frame, plays the idle animation of the preview
# The sheet has the normal poses first, then the same poses with the eyes closed
func _process(delta: float) -> void:
	# If no animation is loaded yet, we do nothing
	if idle_frames.size() == 0:
		return

	# We add the time passed since the last frame
	idle_time = idle_time + delta

	# Half of the frames are the normal poses, we change pose every IDLE_FRAME_TIME
	var pose_count: int = int(idle_frames.size() / 2.0)
	var frame: int = int(idle_time / IDLE_FRAME_TIME) % pose_count

	# When it is time to blink, we take the same pose with the eyes closed
	if idle_time >= next_blink:
		frame = frame + pose_count

		# When the blink is over, we choose a random time for the next one
		if idle_time >= next_blink + BLINK_TIME:
			next_blink = idle_time + randf_range(BLINK_DELAY_MIN, BLINK_DELAY_MAX)

	# We show the chosen frame in the preview
	character_preview.texture = idle_frames[frame]


# Loads the characters from their .tres files, they are sorted by mobility
func load_characters() -> void:
	for i in CHARACTER_ORDER:
		characters.append(load("res://data/character/character" + str(i) + ".tres"))


# Creates one thumbnail button for each character
func build_thumbnails() -> void:
	# The group makes sure only one thumbnail is pressed at a time
	var group: ButtonGroup = ButtonGroup.new()

	for i in range(characters.size()):
		var character: CharacterData = characters[i]

		# When the mobility changes, we add an empty space so the groups are easy to see
		if i > 0 and character.mobility != characters[i - 1].mobility:
			var gap: Control = Control.new()
			gap.custom_minimum_size = Vector2(GROUP_GAP, 0)
			thumbnail_row.add_child(gap)

		# The button stays pressed when clicked and shows the portrait made bigger
		var button: Button = Button.new()
		button.toggle_mode = true
		button.button_group = group
		button.icon = scale_texture(character.portrait, THUMBNAIL_ZOOM)
		button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
		button.custom_minimum_size = THUMBNAIL_SIZE
		button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND

		# The name and the mobility appear in a bubble when the mouse stays on the thumbnail
		button.tooltip_text = character.character_name + " : " + MOBILITY_NAMES[character.mobility]

		# We use the 3 paper images one after the other so the thumbnails are not all the same
		var paper_number: int = i % THUMBNAIL_COUNT + 1
		var paper_path: String = "res://assets/ui/menu/thumb_" + str(paper_number) + ".png"
		var selected_path: String = "res://assets/ui/menu/thumb_selected_" + str(paper_number) + ".png"

		# Normal paper, a bit lighter when hovered, darker when selected
		var paper: StyleBoxTexture = create_paper_box(paper_path)
		var hovered: StyleBoxTexture = create_paper_box(paper_path)
		hovered.modulate_color = HOVERED_PAPER_COLOR
		var selected: StyleBoxTexture = create_paper_box(selected_path)
		selected.modulate_color = SELECTED_PAPER_COLOR

		# We give the button its look for each state, and no frame when it has the focus
		button.add_theme_stylebox_override("normal", paper)
		button.add_theme_stylebox_override("hover", hovered)
		button.add_theme_stylebox_override("pressed", selected)
		button.add_theme_stylebox_override("hover_pressed", selected)
		button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())

		# When the thumbnail is pressed, we call _on_thumbnail_pressed with the number i of the character
		button.pressed.connect(_on_thumbnail_pressed.bind(i))

		# We add the button in the row and keep it in the list
		thumbnail_row.add_child(button)
		thumbnails.append(button)


# Shows the character number index: preview, name, mobility, description and stats
func select_character(index: int) -> void:
	var character: CharacterData = characters[index]

	# If this character is already selected, we do nothing
	if character == selected_character:
		return

	# We save the new character and press its thumbnail
	selected_character = character
	thumbnails[index].button_pressed = true

	# We update the preview, the texts and the stats
	set_idle_frames(character.idle_sheet)
	character_name_label.text = character.character_name
	mobility_label.text = "Profil : " + MOBILITY_NAMES[character.mobility]
	show_flag(character)
	character_description.text = character.description
	animate_preview()

	# We show the two scores of the character with the stats used to compute them, the bars move to the new values
	scores_panel.set_values(GameManager.make_start_stats(character))
	# The money at the start, the briefing then shows what is paid and earned every 4 weeks
	money_label.text = "%d\u00a0€" % character.starting_money


# Shows the flag of the European Union, crossed out outside the EU, and explains it on hover
func show_flag(character: CharacterData) -> void:
	match character.nationality:
		Situation.NATIONALITY_OUTSIDE_EU:
			flag_icon.texture = NON_EU_FLAG
			flag_icon.tooltip_text = "Hors Union européenne.\nTitre de séjour à renouveler, %d travaux par semaine au plus." % GameManager.MAX_WORK_SLOTS_PER_WEEK
		Situation.NATIONALITY_EU:
			flag_icon.texture = EU_FLAG
			flag_icon.tooltip_text = "Citoyenneté de l'Union européenne.\nPas de titre de séjour, pas de limite de travail."
		_:
			flag_icon.texture = EU_FLAG
			flag_icon.tooltip_text = "Nationalité française, donc citoyenneté de l'Union européenne.\nPas de titre de séjour, pas de limite de travail."


# Makes the preview appear with a short fade
func animate_preview() -> void:
	# If the fade is still playing, we stop it
	if preview_tween != null:
		preview_tween.kill()

	# We start invisible and go to fully visible
	character_preview.self_modulate.a = 0.0
	preview_tween = create_tween()
	preview_tween.tween_property(character_preview, "self_modulate:a", 1.0, PREVIEW_FADE_TIME)


# Cuts the idle sheet into square frames for the animation
func set_idle_frames(sheet: Texture2D) -> void:
	# We remove the frames of the old character
	idle_frames.clear()

	# We make the sheet bigger first, then each frame is a square as high as the sheet
	var big_sheet: ImageTexture = scale_texture(sheet, PREVIEW_ZOOM)
	var frame_size: int = big_sheet.get_height()
	var frame_count: int = int(big_sheet.get_width() / float(frame_size))

	for i in range(frame_count):
		# An AtlasTexture shows only one part of the big image
		var frame: AtlasTexture = AtlasTexture.new()
		frame.atlas = big_sheet

		# Each frame is one square further to the right
		frame.region = Rect2(i * frame_size, 0, frame_size, frame_size)
		idle_frames.append(frame)

	# We restart the animation and choose when the first blink happens
	idle_time = 0.0
	next_blink = randf_range(BLINK_DELAY_MIN, BLINK_DELAY_MAX)
	character_preview.texture = idle_frames[0]


# Makes a pixel art image bigger without making it blurry
func scale_texture(texture: Texture2D, factor: int) -> ImageTexture:
	# We take the pixels of the image, make them bigger and create a new texture
	var image: Image = texture.get_image()

	# NEAREST keeps the pixels sharp
	image.resize(image.get_width() * factor, image.get_height() * factor, Image.INTERPOLATE_NEAREST)
	return ImageTexture.create_from_image(image)


# Creates the paper background of a thumbnail from an image
func create_paper_box(texture_path: String) -> StyleBoxTexture:
	var box: StyleBoxTexture = StyleBoxTexture.new()
	box.texture = load(texture_path)

	# Space between the paper border and the portrait
	box.content_margin_left = 16
	box.content_margin_top = 16
	box.content_margin_right = 24
	box.content_margin_bottom = 24
	return box


# Selects the character of the pressed thumbnail
func _on_thumbnail_pressed(index: int) -> void:
	AudioManager.play_click()
	select_character(index)


# Goes back to the mode select screen
func _on_back_pressed() -> void:
	AudioManager.play_click()
	get_tree().change_scene_to_file(MODE_SELECT_PATH)


# Saves the chosen character in GameManager
func _on_confirm_pressed() -> void:
	AudioManager.play_click()
	if selected_character != null:
		# We go to the screen that reminds the character and explains the rules before the game starts
		GameManager.selected_character = selected_character
		get_tree().change_scene_to_file(BRIEFING_PATH)
