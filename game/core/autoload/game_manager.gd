# Autoload that keeps the player choices between the scenes
extends Node

# The two game modes: STORY has an end, INFINITE never ends
enum GameMode { STORY, INFINITE }

# Mode chosen in the mode select screen
var selected_mode: GameMode = GameMode.STORY

# Character chosen in the character select screen
var selected_character: CharacterData = null

const WEEKS_PER_YEAR: int = 52
const RENT_FREQUENCY_WEEKS: int = 4
const RENT_AMOUNT: int = 500
const DEPRESSION_THRESHOLD: float = 20.0
const SCHOOL_PASS_THRESHOLD: float = 50.0
const INFINITE_SCHOOL_THRESHOLD_INCREASE_FACTOR: float = 1.15
const STARTING_MONEY: int = 1500
const SHOP_ITEMS_PER_WEEK: int = 6
# Each week, the gauges lose a bit: the player forgets lessons and sees friends less
const WEEKLY_STAT_DECAY: float = 0.5
const DECAYING_STATS: Array = [StatType.Type.SCIENTIFIC, StatType.Type.LITERATURE, StatType.Type.SOCIAL_LIFE, StatType.Type.LEISURE]

# Alternate names kept explicit for balancing and testability.
const YEAR_DURATION_WEEKS: int = WEEKS_PER_YEAR
const RENT_FREQUENCY: int = RENT_FREQUENCY_WEEKS
const SCHOOL_THRESHOLD: float = SCHOOL_PASS_THRESHOLD
const INFINITE_THRESHOLD_INCREASE_FACTOR: float = INFINITE_SCHOOL_THRESHOLD_INCREASE_FACTOR

const EVENT_SCENE_PATH: String = "res://ui/event/event.tscn"
# Events that can happen to everyone, and events written for one character and their mobility
const EVENT_FOLDER: String = "res://data/event/"
const CHARACTER_EVENT_FOLDER: String = "res://data/event/character/"
const WEEKEND_SCENE_PATH: String = "res://ui/weekend/weekend.tscn"
const END_SCENE_PATH: String = "res://ui/end/end_game.tscn"
const MAIN_MENU_PATH: String = "res://ui/main/main_menu.tscn"

const DEFEAT_RENT: String = "loyer"
const DEFEAT_DEPRESSION: String = "depression"
const DEFEAT_SCHOOL: String = "echec_scolaire"

var current_week: int = 1
var current_year: int = 1
var money: int = STARTING_MONEY
var inventory: Dictionary = {}
var events_remaining_this_week: int = 0
# Days of the week with an event, from 0 for Monday to 4 for Friday
var event_days: Array[int] = []
var current_shop_items: Array[Item] = []
var stats: Dictionary = {}
var current_school_threshold: float = SCHOOL_PASS_THRESHOLD
var is_game_over: bool = false
var has_won: bool = false
var end_reason: String = ""
# True when the week-end screen must play its intro, false when we come back from the shop
var show_weekend_intro: bool = false
# Paths of the character events already seen this year, so each one comes only once a year
var seen_character_events: Array[String] = []
# Weeks of the year with a character event: the year is cut in equal parts,
# one part for each character event, and each one gets a random week of its part
var character_event_weeks: Array[int] = []

signal stats_updated()
signal money_updated(current_money: int)


func start_new_run(character: CharacterData, mode: int = -1) -> void:
	selected_character = character
	if mode >= 0:
		selected_mode = mode as GameMode
	current_week = 1
	current_year = 1
	money = STARTING_MONEY
	inventory.clear()
	events_remaining_this_week = 0
	current_shop_items.clear()
	current_school_threshold = SCHOOL_PASS_THRESHOLD
	is_game_over = false
	has_won = false
	end_reason = ""
	seen_character_events.clear()
	plan_character_events()

	stats.clear()
	if character != null:
		stats = make_start_stats(character)

	if not check_depression():
		return

	renew_shop_items()
	start_week_events()
	stats_updated.emit()
	money_updated.emit(money)
	get_tree().change_scene_to_file(EVENT_SCENE_PATH)


func apply_stat_modifier(modifier: StatModifier) -> void:
	if is_game_over or modifier == null:
		return

	var stat_type: StatType.Type = modifier.get_stat_type()
	if StatType.is_multiplier(stat_type):
		var current_multiplier: float = float(stats.get(stat_type, 1.0))
		stats[stat_type] = clampf(
			current_multiplier + modifier.get_multiplier_bonus(),
			0.5,
			2.0
		)
	else:
		var current_value: float = float(stats.get(stat_type, 0.0))
		stats[stat_type] = clampf(current_value + modifier.get_flat_bonus(), 0.0, 100.0)

	stats_updated.emit()
	check_depression()


func apply_money_change(amount: int) -> void:
	money += amount
	money_updated.emit(money)


func advance_after_event() -> void:
	events_remaining_this_week -= 1
	if events_remaining_this_week > 0:
		get_tree().change_scene_to_file(EVENT_SCENE_PATH)
	else:
		show_weekend_intro = true
		get_tree().change_scene_to_file(WEEKEND_SCENE_PATH)


func start_next_week() -> void:
	if is_game_over:
		return

	if not pay_rent():
		return

	if current_week >= WEEKS_PER_YEAR:
		if not validate_current_year():
			return

		if selected_mode == GameMode.STORY:
			end_run(true)
			return

		current_year += 1
		# A new school year: the character events can happen again
		seen_character_events.clear()
		plan_character_events()
		current_school_threshold = clampf(
			current_school_threshold * INFINITE_SCHOOL_THRESHOLD_INCREASE_FACTOR,
			SCHOOL_PASS_THRESHOLD,
			100.0
		)
		current_week = 1
	else:
		current_week += 1

	apply_weekly_decay()
	if not check_depression():
		return

	renew_shop_items()
	start_week_events()
	get_tree().change_scene_to_file(EVENT_SCENE_PATH)


# Lowers each gauge a bit at the start of a new week
func apply_weekly_decay() -> void:
	for stat_type in DECAYING_STATS:
		stats[stat_type] = clampf(float(stats.get(stat_type, 0.0)) - WEEKLY_STAT_DECAY, 0.0, 100.0)
	stats_updated.emit()


func start_week_events() -> void:
	events_remaining_this_week = randi_range(1, 2)

	# We choose on which days of the week the events happen, from Monday to Friday
	event_days.clear()
	var days: Array[int] = [0, 1, 2, 3, 4]
	days.shuffle()
	for index in range(events_remaining_this_week):
		event_days.append(days[index])
	# The days are sorted so the events follow the order of the week
	event_days.sort()


# Returns the events written for the chosen character
func get_character_events() -> Array[Event]:
	var character_events: Array[Event] = []
	for event in load_events(CHARACTER_EVENT_FOLDER):
		if event.is_for_character(selected_character):
			character_events.append(event)
	return character_events


# Chooses the weeks of the year with a character event, one in each part of the year
# With 4 events, there is one in each quarter
func plan_character_events() -> void:
	character_event_weeks.clear()
	var event_count: int = get_character_events().size()
	for part in range(event_count):
		var first_week: int = 1 + floori(part * WEEKS_PER_YEAR / float(event_count))
		var last_week: int = floori((part + 1) * WEEKS_PER_YEAR / float(event_count))
		character_event_weeks.append(randi_range(first_week, last_week))


# Chooses the next event: one written for the chosen character on its planned week, otherwise a common one
func pick_event() -> Event:
	if character_event_weeks.has(current_week):
		var character_events: Array[Event] = []
		for event in get_character_events():
			if not seen_character_events.has(event.resource_path):
				character_events.append(event)
		if not character_events.is_empty():
			# The week is used, so a second event this week will be a common one
			character_event_weeks.erase(current_week)
			var character_event: Event = character_events.pick_random()
			seen_character_events.append(character_event.resource_path)
			return character_event

	var common_events: Array[Event] = []
	for event in load_events(EVENT_FOLDER):
		if event.is_for_character(selected_character):
			common_events.append(event)
	if common_events.is_empty():
		return null
	return common_events.pick_random()


# Loads all the events of a folder, without its sub folders
func load_events(folder: String) -> Array[Event]:
	var events: Array[Event] = []
	var directory: DirAccess = DirAccess.open(folder)
	if directory == null:
		return events
	directory.list_dir_begin()
	var file_name: String = directory.get_next()
	while file_name != "":
		# In the exported game the files end with .remap, we load them with their first name
		file_name = file_name.trim_suffix(".remap")
		if not directory.current_is_dir() and file_name.ends_with(".tres"):
			var resource: Resource = load(folder + file_name)
			if resource is Event:
				events.append(resource)
		file_name = directory.get_next()
	directory.list_dir_end()
	return events


# Returns the day of the current event, from 0 for Monday to 4 for Friday
func get_current_event_day() -> int:
	var index: int = event_days.size() - events_remaining_this_week
	if index < 0 or index >= event_days.size():
		return -1
	return event_days[index]


func renew_shop_items() -> void:
	current_shop_items.clear()
	var available_items: Array[Item] = []
	var item_directory: DirAccess = DirAccess.open("res://data/item")
	if item_directory != null:
		item_directory.list_dir_begin()
		var file_name: String = item_directory.get_next()
		while file_name != "":
			if not item_directory.current_is_dir() and file_name.ends_with(".tres"):
				var item_resource: Resource = load("res://data/item/" + file_name)
				if item_resource is Item:
					available_items.append(item_resource)
			file_name = item_directory.get_next()
		item_directory.list_dir_end()

	available_items.shuffle()
	var item_count: int = min(SHOP_ITEMS_PER_WEEK, available_items.size())
	for index in range(item_count):
		current_shop_items.append(available_items[index])


# Every 4 weeks, the player pays the rent and the subscriptions, and gets the money they earn
func pay_rent() -> bool:
	if current_week % RENT_FREQUENCY_WEEKS != 0:
		return true
	var balance: int = get_monthly_balance()
	if money + balance < 0:
		end_run(false, DEFEAT_RENT)
		return false
	money += balance
	money_updated.emit(money)
	return true


# What the player earns and pays every 4 weeks: an array of [name, amount]
# A negative amount is paid, a positive one is earned, the rent is always first
func get_monthly_lines() -> Array:
	var lines: Array = [["Loyer", -RENT_AMOUNT]]
	# Each subscription bought in the shop is paid once for each copy owned
	for item in inventory:
		var count: int = int(inventory[item])
		if count > 0 and item.get_monthly_price() > 0:
			lines.append([item.get_item_name(), -int(item.get_monthly_price()) * count])
	return lines


# Total of the monthly lines, negative when the player pays more than they earn
func get_monthly_balance() -> int:
	var balance: int = 0
	for line in get_monthly_lines():
		balance += line[1]
	return balance


# Week at the end of which the next payment is made
func get_next_payment_week() -> int:
	return current_week + (RENT_FREQUENCY_WEEKS - current_week % RENT_FREQUENCY_WEEKS) % RENT_FREQUENCY_WEEKS


func validate_current_year() -> bool:
	if get_academic_score() < current_school_threshold:
		end_run(false, DEFEAT_SCHOOL)
		return false
	return true


func check_depression() -> bool:
	if get_well_being_score() < DEPRESSION_THRESHOLD:
		end_run(false, DEFEAT_DEPRESSION)
		return false
	return true


# Stats of a character at the start of a game
func make_start_stats(character: CharacterData) -> Dictionary:
	return {
		StatType.Type.SCIENTIFIC: float(character.scientific),
		StatType.Type.LITERATURE: float(character.literature),
		StatType.Type.METHODOLOGY: clampf(character.methodology, 0.5, 2.0),
		StatType.Type.ATTENDANCE: clampf(character.attendance, 0.5, 2.0),
		StatType.Type.SLEEP: clampf(character.sleep, 0.5, 2.0),
		StatType.Type.SOCIAL_LIFE: float(character.social_life),
		StatType.Type.LEISURE: float(character.hobby),
	}


func get_academic_score() -> float:
	return compute_academic_score(stats)


func get_well_being_score() -> float:
	return compute_well_being_score(stats)


# School results of any stats: mean of science and literature,
# multiplied by the mean of methodology and attendance
func compute_academic_score(values: Dictionary) -> float:
	var academic_base: float = (
		float(values.get(StatType.Type.SCIENTIFIC, 0.0))
		+ float(values.get(StatType.Type.LITERATURE, 0.0))
	) * 0.5
	var academic_multipliers: float = (
		float(values.get(StatType.Type.METHODOLOGY, 1.0))
		+ float(values.get(StatType.Type.ATTENDANCE, 1.0))
	) * 0.5
	return clampf(academic_base * academic_multipliers, 0.0, 100.0)


# Mood of any stats: mean of social life and leisure, multiplied by the sleep
func compute_well_being_score(values: Dictionary) -> float:
	var well_being_base: float = (
		float(values.get(StatType.Type.SOCIAL_LIFE, 0.0))
		+ float(values.get(StatType.Type.LEISURE, 0.0))
	) * 0.5
	var sleep_multiplier: float = float(values.get(StatType.Type.SLEEP, 1.0))
	return clampf(well_being_base * sleep_multiplier, 0.0, 100.0)


func buy_item(item: Item, quantity: int) -> bool:
	if item == null or quantity <= 0:
		return false
	var total_price: int = quantity * int(item.get_price())
	if money < total_price:
		return false
	var currently_owned: int = int(inventory.get(item, 0))
	var quantity_to_add: int = min(quantity, item.get_max_owned() - currently_owned)
	if quantity_to_add <= 0:
		return false

	money -= quantity_to_add * int(item.get_price())
	inventory[item] = currently_owned + quantity_to_add
	for modifier in item.get_stat_modifiers():
		for copy_index in range(quantity_to_add):
			apply_stat_modifier(modifier)
	money_updated.emit(money)
	return true


func sell_item(item: Item, quantity: int) -> bool:
	if item == null or quantity <= 0:
		return false
	var currently_owned: int = int(inventory.get(item, 0))
	var quantity_to_sell: int = min(quantity, currently_owned)
	if quantity_to_sell <= 0:
		return false

	money += quantity_to_sell * int(item.get_sell_price())
	inventory[item] = currently_owned - quantity_to_sell
	if inventory[item] <= 0:
		inventory.erase(item)
	for modifier in item.get_stat_modifiers():
		var reversed_modifier: StatModifier = StatModifier.new()
		reversed_modifier._stat_type = modifier.get_stat_type()
		reversed_modifier._flat_bonus = -modifier.get_flat_bonus() * quantity_to_sell
		reversed_modifier._multiplier_bonus = -modifier.get_multiplier_bonus() * quantity_to_sell
		apply_stat_modifier(reversed_modifier)
	money_updated.emit(money)
	return true


func end_run(did_win: bool, reason: String = "") -> void:
	is_game_over = true
	has_won = did_win
	end_reason = reason
	get_tree().change_scene_to_file(END_SCENE_PATH)
