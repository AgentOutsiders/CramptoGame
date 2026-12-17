# Autoload that keeps the player choices between the scenes
extends Node

# The two game modes: SEMESTER is one semester, YEAR chains the two semesters of a school year
enum GameMode { SEMESTER, YEAR }

# The two moments of a school day where the player makes a choice
enum DaySlot { MORNING, EVENING }

# Mode chosen in the mode select screen
var selected_mode: GameMode = GameMode.SEMESTER

# Character chosen in the character select screen
var selected_character: CharacterData = null

# One semester lasts 16 weeks: from September to Christmas, or from January to May
const SEMESTER_DURATION_WEEKS: int = 16
# Number of semesters in the year mode
const SEMESTERS_PER_YEAR: int = 2
# School days of a week, from Monday (0) to Friday (4), each one has a morning and an evening
const SCHOOL_DAYS_PER_WEEK: int = 5
const SLOTS_PER_DAY: int = 2
# Number of "Imprévus" in a week, each one on a random moment of the week
const IMPREVUS_PER_WEEK: int = 2
# Full names of the days, used in the titles of the day screen
const DAY_NAMES: Array[String] = ["Lundi", "Mardi", "Mercredi", "Jeudi", "Vendredi", "Samedi", "Dimanche"]
# Students from outside the European Union can only work a limited number of hours:
# in the game, it is a number of work moments in a week
# TODO à vérifier : 964 heures par an (60 % de la durée légale), soit environ 20 h par semaine pour un titre de séjour étudiant
const MAX_WORK_SLOTS_PER_WEEK: int = 3

# The rent, the grants and the money of the parents come every 4 weeks, their amounts are in the character data
const RENT_FREQUENCY_WEEKS: int = 4
# CROUS grant: from this number of classes skipped in a semester, the grant is suspended until the end of the semester
# TODO à vérifier : le boursier CROUS doit être assidu aux cours et aux examens, sinon le versement peut être suspendu
# et le CROUS peut demander le remboursement. Le nombre de 4 absences est un choix de jeu
const CROUS_MAX_ABSENCES: int = 4
# Merit grant: at the Friday test of this week, the school score must be at least MERIT_MIN_SCORE,
# otherwise the grant is cut by half until the end of the semester
# TODO à vérifier : les bourses d'excellence (gouvernement du pays d'origine, bourses des universités) demandent
# souvent de bons résultats. Le seuil de 12 et la baisse de moitié sont des choix de jeu
const MERIT_REVIEW_WEEK: int = 8
const MERIT_MIN_SCORE: float = 12.0
const MERIT_REDUCED_RATE: float = 0.5
# Number of evenings needed to finish the online file of the residence permit
# The characters who are still learning French need one more evening for the forms
const PERMIT_FILE_EVENINGS: int = 1
const PERMIT_FILE_EVENINGS_LEARNING_FRENCH: int = 2
const DEPRESSION_THRESHOLD: float = 20.0
# The test is on Friday (day 4), after the choice of the morning
const TEST_DAY: int = 4
# Money at the start when no character is chosen (a scene started alone for a test)
const STARTING_MONEY: int = 500
const SHOP_ITEMS_PER_WEEK: int = 6
# Each week, the social life and the leisure lose a bit: the player sees friends less
const WEEKLY_STAT_DECAY: float = 0.5
const DECAYING_STATS: Array = [StatType.Type.SOCIAL_LIFE, StatType.Type.LEISURE]
# Each week, the player forgets a part of what they learned: the knowledge loses
# this part of what it has above the base level. Without work, it goes down to the base level
const KNOWLEDGE_STATS: Array = [StatType.Type.KNOWLEDGE]
const KNOWLEDGE_BASE: float = 40.0
const KNOWLEDGE_FORGET_RATE: float = 0.5
# Each week, the methodology and the attendance go back a bit to normal (x1): good habits must be kept
const HABIT_STATS: Array = [StatType.Type.METHODOLOGY, StatType.Type.ATTENDANCE]
const HABIT_NORMAL: float = 1.0
const HABIT_RETURN_RATE: float = 0.25
# A morning choice that is not a class is an absence: the attendance goes down
const ABSENCE_ATTENDANCE_LOSS: float = -0.04

# Screen of the school days: it shows the choices of the morning and the evening, and the "Imprévus"
const DAY_SCENE_PATH: String = "res://ui/event/event.tscn"
# Choices of the mornings and the evenings
const CHOICE_FOLDER: String = "res://data/choice/"
# "Imprévus": everyday problems that can happen to everyone
const EVENT_FOLDER: String = "res://data/event/"
# Objects sold in the shop
const ITEM_FOLDER: String = "res://data/item/"
const TEST_SCENE_PATH: String = "res://ui/test/friday_test.tscn"
const WEEKEND_SCENE_PATH: String = "res://ui/weekend/weekend.tscn"
const END_SCENE_PATH: String = "res://ui/end/end_game.tscn"
const MAIN_MENU_PATH: String = "res://ui/main/main_menu.tscn"

const DEFEAT_RENT: String = "loyer"
const DEFEAT_DEPRESSION: String = "depression"
const DEFEAT_SCHOOL: String = "echec_scolaire"
const DEFEAT_OQTF: String = "oqtf"

# Residence permit: the online file must be sent at least this number of weeks before the appointment at the prefecture
# TODO à vérifier : le délai pour obtenir un rendez-vous en préfecture après le dépôt en ligne (ANEF) varie selon les préfectures
const PERMIT_APPOINTMENT_DELAY_WEEKS: int = 1
# The price of the appointment (75 €) is the _money_impact of data/choice/aller_a_la_prefecture.tres
# TODO à vérifier : taxe de 75 € (50 € de taxe + 25 € de droit de timbre) pour le renouvellement d'un titre de séjour étudiant

# Week of the current semester, from 1 to SEMESTER_DURATION_WEEKS
var current_week: int = 1
# Semester of the school year, 1 or 2
var current_semester: int = 1
# Day of the week, from 0 for Monday to 4 for Friday
var current_day: int = 0
var current_slot: DaySlot = DaySlot.MORNING
# True once a week has been started, false when the day screen is launched alone for a test
var is_week_started: bool = false
# Moments of the week with an "Imprévu", each one is day * SLOTS_PER_DAY + slot
# They are in a queue (FIFO), in the order of the week: the next "Imprévu" is always at the front,
# and it leaves the queue once the player has answered it
var imprevu_queue: Queue = Queue.new()
# What the player did this week: number of choices of each category (ChoiceCategory.Type)
var week_category_counts: Dictionary = {}
# Classes followed and skipped this week, and skipped since the start of the semester
# Every morning choice that is not "Cours" is a skipped class
var classes_attended_this_week: int = 0
var classes_skipped_this_week: int = 0
var classes_skipped_this_semester: int = 0
# Moments of work this week, limited for the students from outside the European Union
var work_slots_this_week: int = 0
# True once the test of this week is done
var is_test_done_this_week: bool = false
# School scores of the Friday tests of the current semester, and the last score of each finished semester
var test_scores: Array[float] = []
var semester_scores: Array[float] = []
var money: int = STARTING_MONEY
var inventory: Dictionary = {}
var current_shop_items: Array[Item] = []
var stats: Dictionary = {}
var is_game_over: bool = false
var has_won: bool = false
var end_reason: String = ""
# True when the week-end screen must play its intro, false when we come back from the shop
var show_weekend_intro: bool = false
# Paths of the "Imprévus" already seen, so the same one does not come back before the others
# It is a hash table used as a set (the value is always true): checking a path is O(1) on average
var seen_imprevus: StringHashMap = StringHashMap.new()
# Resources already loaded, for each folder: folder -> Array[Resource]
# The files of a folder do not change during the game, so each folder is read only once
var resource_cache: StringHashMap = StringHashMap.new()
# Residence permit: week where the online file was sent (0 when it is not sent yet), and true once it is renewed
# Number of evenings already spent on the online file, it is sent when they reach get_permit_file_evenings()
var permit_file_evenings: int = 0
var permit_file_week: int = 0
var is_permit_renewed: bool = false
# Grants: the CROUS grant is suspended after too many classes skipped, the merit grant is cut when the average is too low
# Both come back at the start of the next semester
var is_scholarship_suspended: bool = false
var is_scholarship_reduced: bool = false

signal stats_updated()
signal money_updated(current_money: int)


func start_new_run(character: CharacterData, mode: int = -1) -> void:
	selected_character = character
	if mode >= 0:
		selected_mode = mode as GameMode
	current_week = 1
	current_semester = 1
	classes_skipped_this_semester = 0
	test_scores.clear()
	semester_scores.clear()
	money = character.starting_money if character != null else STARTING_MONEY
	inventory.clear()
	current_shop_items.clear()
	is_game_over = false
	has_won = false
	end_reason = ""
	permit_file_evenings = 0
	permit_file_week = 0
	is_permit_renewed = false
	seen_imprevus.clear()
	is_scholarship_suspended = false
	is_scholarship_reduced = false

	stats.clear()
	if character != null:
		stats = make_start_stats(character)

	if not check_depression():
		return

	renew_shop_items()
	start_week()
	stats_updated.emit()
	money_updated.emit(money)
	get_tree().change_scene_to_file(DAY_SCENE_PATH)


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


# Starts a week on Monday morning and chooses the moments of the week with an "Imprévu"
func start_week() -> void:
	is_week_started = true
	current_day = 0
	current_slot = DaySlot.MORNING
	week_category_counts.clear()
	classes_attended_this_week = 0
	classes_skipped_this_week = 0
	work_slots_this_week = 0
	is_test_done_this_week = false
	check_permit_file_by_parents()

	imprevu_queue.clear()
	var slots: Array[int] = []
	for index in range(SCHOOL_DAYS_PER_WEEK * SLOTS_PER_DAY):
		slots.append(index)
	slots.shuffle()
	var picked_slots: Array[int] = []
	for index in range(IMPREVUS_PER_WEEK):
		picked_slots.append(slots[index])
	# The moments are put in the queue in the order of the week, the first one first
	picked_slots.sort()
	for slot in picked_slots:
		imprevu_queue.enqueue(slot)


# Number of the current moment of the week, from 0 (Monday morning) to 9 (Friday evening)
func get_slot_index() -> int:
	return current_day * SLOTS_PER_DAY + current_slot


# True when an "Imprévu" happens now, before the choices of this moment
# The moments of the week come in order and each "Imprévu" is answered before the next moment,
# so only the front of the queue has to be checked
func has_imprevu_now() -> bool:
	return not imprevu_queue.is_empty() and imprevu_queue.front() == get_slot_index()


# Called when the player has answered the "Imprévu" of this moment
func complete_imprevu() -> void:
	if has_imprevu_now():
		imprevu_queue.dequeue()


# Choices of the current moment of the day, in the order of their cards
# The unavailable choices are kept: they are shown in grey with the reason
func get_slot_choices() -> Array[Choice]:
	var choices: Array[Choice] = []
	for resource in load_resources(CHOICE_FOLDER):
		if resource is Choice and resource.is_for_slot(current_slot):
			choices.append(resource)
	# The cards are sorted by their order with a heap sort, the smallest order first
	var sorted_choices: Array[Choice] = []
	sorted_choices.assign(Heap.heap_sort(choices, func(first: Choice, second: Choice) -> bool: return first.get_order() < second.get_order()))
	return sorted_choices


# Counts what the player did with the choice of this moment: classes followed or skipped, work...
func record_day_choice(choice: Choice) -> void:
	var category: ChoiceCategory.Type = choice.get_category()
	week_category_counts[category] = int(week_category_counts.get(category, 0)) + 1
	if current_slot == DaySlot.MORNING:
		if category == ChoiceCategory.Type.COURS:
			classes_attended_this_week += 1
		else:
			classes_skipped_this_week += 1
			classes_skipped_this_semester += 1
			check_crous_scholarship()
	if category == ChoiceCategory.Type.TRAVAIL:
		work_slots_this_week += 1
	# The steps of the residence permit renewal
	match choice.get_permit_step():
		Choice.PERMIT_STEP_FILE:
			permit_file_evenings += 1
			if permit_file_evenings >= get_permit_file_evenings():
				permit_file_week = current_week
		Choice.PERMIT_STEP_APPOINTMENT:
			is_permit_renewed = true


# Number of choices of a category made this week
func get_week_count(category: ChoiceCategory.Type) -> int:
	return int(week_category_counts.get(category, 0))


# Goes to the next moment of the week, after the player has made the choice of this one
# Returns false when the week is over: the week-end screen is then opened
func complete_slot() -> bool:
	if is_game_over:
		return false
	if current_slot == DaySlot.MORNING:
		current_slot = DaySlot.EVENING
		# On Friday, the test comes between the morning and the evening
		if current_day == TEST_DAY and not is_test_done_this_week:
			get_tree().change_scene_to_file(TEST_SCENE_PATH)
			return false
		return true

	current_slot = DaySlot.MORNING
	current_day += 1
	if current_day < SCHOOL_DAYS_PER_WEEK:
		return true

	show_weekend_intro = true
	get_tree().change_scene_to_file(WEEKEND_SCENE_PATH)
	return false


# Name of the current moment, like "Lundi matin" or "Vendredi soir"
func get_slot_title() -> String:
	var moment: String = "matin" if current_slot == DaySlot.MORNING else "soir"
	return DAY_NAMES[current_day] + " " + moment


# Text of the week tag: "Semaine 3/16", with the semester in the year mode
func get_week_text() -> String:
	var text: String = "Semaine %d/%d" % [current_week, SEMESTER_DURATION_WEEKS]
	if selected_mode == GameMode.YEAR:
		text = ("Semestre %d · " % current_semester) + text
	return text


# Number of the season background of the current week
# The first semester goes from September to Christmas, the second one from January to June
func get_season_index() -> int:
	var progress: float = (current_week - 1) / float(SEMESTER_DURATION_WEEKS)
	var first_count: int = SeasonBackground.FIRST_SEMESTER_BACKGROUNDS
	if (current_semester - 1) % SEMESTERS_PER_YEAR == 0:
		return floori(progress * first_count)
	var second_count: int = SeasonBackground.FILES.size() - first_count
	return first_count + floori(progress * second_count)


func start_next_week() -> void:
	if is_game_over:
		return

	if not pay_rent():
		return
	check_merit_scholarship()

	if not check_residence_permit():
		return

	# Each Friday test was passed, otherwise the game would be over: at the end of the semester, it is validated
	if current_week >= SEMESTER_DURATION_WEEKS:
		if selected_mode == GameMode.SEMESTER or current_semester >= SEMESTERS_PER_YEAR:
			end_run(true)
			return

		current_semester += 1
		classes_skipped_this_semester = 0
		# The last school score of the finished semester is kept, the new semester starts without tests
		semester_scores.append(get_last_test_score())
		test_scores.clear()
		# A new semester: all the "Imprévus" can happen again
		seen_imprevus.clear()
		# The grants are paid normally again
		is_scholarship_suspended = false
		is_scholarship_reduced = false
		current_week = 1
	else:
		current_week += 1

	apply_weekly_decay()
	if not check_depression():
		return

	renew_shop_items()
	start_week()
	get_tree().change_scene_to_file(DAY_SCENE_PATH)


# Lowers each gauge a bit at the start of a new week
func apply_weekly_decay() -> void:
	for stat_type in DECAYING_STATS:
		stats[stat_type] = clampf(float(stats.get(stat_type, 0.0)) - WEEKLY_STAT_DECAY, 0.0, 100.0)
	# The objects of the shop keep their bonus: the base level and the normal habit include it
	for stat_type in KNOWLEDGE_STATS:
		var value: float = float(stats.get(stat_type, 0.0))
		var base: float = KNOWLEDGE_BASE + get_item_bonus(stat_type)
		if value > base:
			stats[stat_type] = clampf(value - (value - base) * KNOWLEDGE_FORGET_RATE, 0.0, 100.0)
	for stat_type in HABIT_STATS:
		var value: float = float(stats.get(stat_type, HABIT_NORMAL))
		var normal: float = HABIT_NORMAL + get_item_bonus(stat_type)
		stats[stat_type] = clampf(value - (value - normal) * HABIT_RETURN_RATE, 0.5, 2.0)
	stats_updated.emit()


# Chooses the next "Imprévu" among the ones that can happen to the chosen character
func pick_event() -> Event:
	var common_events: Array[Event] = []
	for event in load_events(EVENT_FOLDER):
		if event.is_for_character(selected_character):
			common_events.append(event)
	if common_events.is_empty():
		return null
	# The events not seen yet come first: when all of them were seen, the list starts again
	var new_events: Array[Event] = []
	for event in common_events:
		if not seen_imprevus.contains(event.resource_path):
			new_events.append(event)
	if new_events.is_empty():
		seen_imprevus.clear()
		new_events = common_events
	var picked_event: Event = new_events.pick_random()
	seen_imprevus.set_value(picked_event.resource_path, true)
	return picked_event


# Loads all the events of a folder, without its sub folders
func load_events(folder: String) -> Array[Event]:
	var events: Array[Event] = []
	for resource in load_resources(folder):
		if resource is Event:
			events.append(resource)
	return events


# Loads all the resources (.tres files) of a folder, without its sub folders
# The folder is read once, then its resources come from the cache: the Array must not be changed
func load_resources(folder: String) -> Array[Resource]:
	if resource_cache.contains(folder):
		return resource_cache.get_value(folder)
	var resources: Array[Resource] = []
	var directory: DirAccess = DirAccess.open(folder)
	if directory == null:
		return resources
	directory.list_dir_begin()
	var file_name: String = directory.get_next()
	while file_name != "":
		# In the exported game the files end with .remap, we load them with their first name
		file_name = file_name.trim_suffix(".remap")
		if not directory.current_is_dir() and file_name.ends_with(".tres"):
			var resource: Resource = load(folder + file_name)
			if resource != null:
				resources.append(resource)
		file_name = directory.get_next()
	directory.list_dir_end()
	resource_cache.set_value(folder, resources)
	return resources


func renew_shop_items() -> void:
	current_shop_items.clear()
	var available_items: Array[Item] = []
	# load_resources also finds the files renamed .tres.remap in the exported game
	for resource in load_resources(ITEM_FOLDER):
		if resource is Item:
			available_items.append(resource)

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
	var lines: Array = get_situation_lines(selected_character, true)
	# Each subscription bought in the shop is paid once for each copy owned
	for item in inventory:
		var count: int = int(inventory[item])
		if count > 0 and item.get_monthly_price() > 0:
			lines.append([item.get_item_name(), -int(item.get_monthly_price()) * count])
	return lines


# The lines of the monthly payments that come from the situation of a character: rent, grant, money of the parents
# With is_game_state false, the grant is shown in full: used by the briefing, before the game starts
func get_situation_lines(character: CharacterData, is_game_state: bool) -> Array:
	var lines: Array = []
	if character == null:
		return lines
	match character.rent_payer:
		Situation.RENT_PAID_BY_SELF:
			lines.append(["Loyer", -character.rent_amount])
		Situation.RENT_PAID_BY_PARENTS_VALUE:
			lines.append(["Loyer", -character.rent_amount])
			lines.append(["Loyer payé par tes parents", character.rent_amount])
		Situation.RENT_LIVES_WITH_PARENTS:
			if character.rent_amount > 0:
				lines.append(["Participation à la maison", -character.rent_amount])
			else:
				lines.append(["Loyer (chez tes parents)", 0])
		Situation.RENT_HOST_FAMILY:
			lines.append(["Famille d'accueil", -character.rent_amount])
	if character.scholarship_amount > 0:
		if is_game_state:
			lines.append([get_scholarship_name(), get_scholarship_payment()])
		else:
			lines.append([get_scholarship_name_of(character), character.scholarship_amount])
	if character.family_support > 0:
		if character.rent_payer == Situation.RENT_HOST_FAMILY:
			lines.append(["Part payée par tes parents", character.family_support])
		else:
			lines.append(["Virement de tes parents", character.family_support])
	return lines


# Total of the monthly lines, negative when the player pays more than they earn
func get_monthly_balance() -> int:
	var balance: int = 0
	for line in get_monthly_lines():
		balance += line[1]
	return balance


# Name of the grant of the chosen character, with its state, as written in the monthly lines
func get_scholarship_name() -> String:
	var name: String = get_scholarship_name_of(selected_character)
	if is_scholarship_suspended:
		return name + " (suspendue)"
	if is_scholarship_reduced:
		return name + " (réduite)"
	return name


# Name of the grant of a character, without its state
func get_scholarship_name_of(character: CharacterData) -> String:
	if character != null and character.scholarship == CharacterData.SCHOLARSHIP_CROUS:
		return "Bourse CROUS"
	if character != null and character.scholarship == CharacterData.SCHOLARSHIP_MERIT:
		return "Bourse au mérite"
	if character != null and character.scholarship == CharacterData.SCHOLARSHIP_HOUSING:
		return "Aide au logement (CAF)"
	return "Bourse"


# Money of the grant paid every 4 weeks, with its suspension or its cut
func get_scholarship_payment() -> int:
	if selected_character == null or is_scholarship_suspended:
		return 0
	if is_scholarship_reduced:
		return roundi(selected_character.scholarship_amount * MERIT_REDUCED_RATE)
	return selected_character.scholarship_amount


func has_crous_scholarship() -> bool:
	return selected_character != null and selected_character.scholarship == CharacterData.SCHOLARSHIP_CROUS


func has_merit_scholarship() -> bool:
	return selected_character != null and selected_character.scholarship == CharacterData.SCHOLARSHIP_MERIT


# The CROUS grant is suspended once the player has skipped too many classes this semester
func check_crous_scholarship() -> void:
	if has_crous_scholarship() and classes_skipped_this_semester >= CROUS_MAX_ABSENCES:
		is_scholarship_suspended = true


# At the end of the review week, the merit grant is cut when the school score of its test was too low
func check_merit_scholarship() -> void:
	if has_merit_scholarship() and current_week == MERIT_REVIEW_WEEK and has_test_scores() and get_last_test_score() < MERIT_MIN_SCORE:
		is_scholarship_reduced = true


# Number of evenings the chosen character needs to finish the online file of the residence permit
func get_permit_file_evenings() -> int:
	if selected_character != null and selected_character.is_learning_french:
		return PERMIT_FILE_EVENINGS_LEARNING_FRENCH
	return PERMIT_FILE_EVENINGS


# Week at the end of which the next payment is made
func get_next_payment_week() -> int:
	return current_week + (RENT_FREQUENCY_WEEKS - current_week % RENT_FREQUENCY_WEEKS) % RENT_FREQUENCY_WEEKS


# The player takes the test of this week: the school score of the moment is kept
# Returns true when the test is passed. When it is not, the screen of the test shows the result
# then calls end_run with DEFEAT_SCHOOL
func take_friday_test() -> bool:
	var score: float = get_school_score()
	test_scores.append(score)
	is_test_done_this_week = true
	return FridayTest.is_passing(score)


# True when the player has passed at least one test this semester
func has_test_scores() -> bool:
	return not test_scores.is_empty()


# School score of the last test of this semester, 0 before the first test
func get_last_test_score() -> float:
	if test_scores.is_empty():
		return 0.0
	return test_scores.back()


# School score of the player now, out of 20: it decides the Friday test
func get_school_score() -> float:
	return FridayTest.get_score(stats)


func check_depression() -> bool:
	if get_well_being_score() < DEPRESSION_THRESHOLD:
		end_run(false, DEFEAT_DEPRESSION)
		return false
	return true


# Stats of a character at the start of a game
func make_start_stats(character: CharacterData) -> Dictionary:
	return {
		StatType.Type.KNOWLEDGE: float(character.knowledge),
		StatType.Type.METHODOLOGY: clampf(character.methodology, 0.5, 2.0),
		StatType.Type.ATTENDANCE: clampf(character.attendance, 0.5, 2.0),
		StatType.Type.SLEEP: clampf(character.sleep, 0.5, 2.0),
		StatType.Type.SOCIAL_LIFE: float(character.social_life),
		StatType.Type.LEISURE: float(character.hobby),
	}


# Bonus given to a stat by the objects the player owns: flat points, or a multiplier bonus
func get_item_bonus(stat_type: StatType.Type) -> float:
	var bonus: float = 0.0
	for item in inventory:
		for modifier in item.get_stat_modifiers():
			if modifier.get_stat_type() != stat_type:
				continue
			if StatType.is_multiplier(stat_type):
				bonus += modifier.get_multiplier_bonus() * int(inventory[item])
			else:
				bonus += modifier.get_flat_bonus() * int(inventory[item])
	return bonus


# True when this choice of the day makes the player miss the class of the morning
func is_absence(choice: Choice) -> bool:
	var category: ChoiceCategory.Type = choice.get_category()
	return current_slot == DaySlot.MORNING and category != ChoiceCategory.Type.COURS and category != ChoiceCategory.Type.NONE


# All the effects of a choice on the stats: its own effects, and the loss of attendance of an absence
# is_day_choice is false for the choices of an "Imprévu", which are never an absence
func get_choice_effects(choice: Choice, is_day_choice: bool) -> Array[StatModifier]:
	var effects: Array[StatModifier] = choice.get_stat_modifiers().duplicate()
	if is_day_choice and is_absence(choice):
		var absence: StatModifier = StatModifier.new()
		absence._stat_type = StatType.Type.ATTENDANCE
		absence._multiplier_bonus = ABSENCE_ATTENDANCE_LOSS
		effects.append(absence)
	return effects


# Stats of the player after the given modifiers, without changing the real stats
# Used to show what a choice or an activity would change
func get_stats_after(modifiers: Array[StatModifier]) -> Dictionary:
	var result: Dictionary = stats.duplicate()
	for modifier in modifiers:
		var type: StatType.Type = modifier.get_stat_type()
		if StatType.is_multiplier(type):
			result[type] = clampf(float(result.get(type, 1.0)) + modifier.get_multiplier_bonus(), 0.5, 2.0)
		else:
			result[type] = clampf(float(result.get(type, 0.0)) + modifier.get_flat_bonus(), 0.0, 100.0)
	return result


func get_well_being_score() -> float:
	return compute_well_being_score(stats)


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


# Uses up one copy of an item during an "Imprévu": it leaves the inventory and its bonus goes away
func use_item(item: Item) -> void:
	var currently_owned: int = int(inventory.get(item, 0))
	if item == null or currently_owned <= 0:
		return
	inventory[item] = currently_owned - 1
	if inventory[item] <= 0:
		inventory.erase(item)
	for modifier in item.get_stat_modifiers():
		var reversed_modifier: StatModifier = StatModifier.new()
		reversed_modifier._stat_type = modifier.get_stat_type()
		reversed_modifier._flat_bonus = -modifier.get_flat_bonus()
		reversed_modifier._multiplier_bonus = -modifier.get_multiplier_bonus()
		apply_stat_modifier(reversed_modifier)


# True when the chosen character has a residence permit to renew this game
func needs_residence_permit() -> bool:
	return selected_character != null and selected_character.residence_permit_week > 0


# Week of the first semester where the residence permit expires
func get_permit_deadline_week() -> int:
	if selected_character == null:
		return 0
	return selected_character.residence_permit_week


# True when the parents send the online file of the residence permit for the chosen character
func is_permit_file_by_parents() -> bool:
	return needs_residence_permit() and selected_character.permit_file_by_parents_week > 0


# On the week chosen in the character data, the parents send the online file: the prefecture opens a week later
func check_permit_file_by_parents() -> void:
	if current_semester == 1 and is_permit_file_by_parents() and permit_file_week == 0 \
			and current_week >= selected_character.permit_file_by_parents_week:
		permit_file_week = current_week


# True when the residence permit still has to be renewed
func is_permit_pending() -> bool:
	return needs_residence_permit() and not is_permit_renewed


# First week where the appointment at the prefecture can be made, 0 when the online file is not sent
func get_permit_appointment_week() -> int:
	if permit_file_week == 0:
		return 0
	return permit_file_week + PERMIT_APPOINTMENT_DELAY_WEEKS


# Reason why a step of the residence permit cannot be done now, empty when it can
func get_permit_locked_reason(step: int) -> String:
	if not needs_residence_permit():
		return ""
	if is_permit_renewed:
		return "Ton titre de séjour est déjà renouvelé."
	if step == Choice.PERMIT_STEP_FILE and permit_file_week > 0:
		return "Ton dossier est déjà envoyé."
	if step == Choice.PERMIT_STEP_APPOINTMENT:
		if permit_file_week == 0 and is_permit_file_by_parents():
			return "Tes parents n'ont pas encore envoyé ton dossier en ligne."
		if permit_file_week == 0 and permit_file_evenings > 0:
			return "Termine d'abord ton dossier en ligne (%d/%d soirs)." % [permit_file_evenings, get_permit_file_evenings()]
		if permit_file_week == 0:
			return "Envoie d'abord ton dossier en ligne (le soir)."
		if current_week < get_permit_appointment_week():
			return "Ton rendez-vous est la semaine prochaine."
	return ""


# At the end of the week where the residence permit expires, a permit that is not renewed ends the game
# Returns false when the game is over
func check_residence_permit() -> bool:
	if current_semester == 1 and is_permit_pending() and current_week >= get_permit_deadline_week():
		end_run(false, DEFEAT_OQTF)
		return false
	return true
