# Test of every Friday afternoon: the higher the school stats, the better the chance to get a good grade
# The school level is the mean of science and literature, multiplied by the mean of methodology and attendance
# The grade is drawn around the grade of this level, so a good level does not always give a good grade
class_name FridayTest

# Stats used for the level, in the order they are shown on the copy
const LEVEL_STATS: Array = [StatType.Type.SCIENTIFIC, StatType.Type.LITERATURE, StatType.Type.METHODOLOGY, StatType.Type.ATTENDANCE]
# A level of 100 gives 20/20: the expected grade is the level divided by 5
const LEVEL_PER_POINT: float = 5.0
# The second semester of the year mode is harder: the expected grade loses this number of points
const SECOND_SEMESTER_POINTS: float = 1.0
# The grade can be up to this number of points above or under the expected grade
const GRADE_RANGE: float = 4.0
# A grade of 10 or more is a success
const PASS_GRADE: float = 10.0
const MAX_GRADE: float = 20.0


# School level of the given stats, between 0 and 100
static func get_level(values: Dictionary) -> float:
	var knowledge: float = (float(values.get(StatType.Type.SCIENTIFIC, 0.0)) + float(values.get(StatType.Type.LITERATURE, 0.0))) * 0.5
	var work: float = (float(values.get(StatType.Type.METHODOLOGY, 1.0)) + float(values.get(StatType.Type.ATTENDANCE, 1.0))) * 0.5
	return clampf(knowledge * work, 0.0, 100.0)


# Grade expected with the given stats, before the random part, between 0 and 20
static func get_expected_grade(values: Dictionary, semester: int) -> float:
	var grade: float = get_level(values) / LEVEL_PER_POINT
	if semester >= 2:
		grade -= SECOND_SEMESTER_POINTS
	return clampf(grade, 0.0, MAX_GRADE)


# Chance to get 10 or more with the given stats, between 0 and 1
# The grade is a random number between expected - GRADE_RANGE and expected + GRADE_RANGE, then rounded
static func get_success_chance(values: Dictionary, semester: int) -> float:
	var expected: float = get_expected_grade(values, semester)
	return clampf((expected + GRADE_RANGE - (PASS_GRADE - 0.5)) / (2.0 * GRADE_RANGE), 0.0, 1.0)


# Chance of the player now, with their real stats
static func get_current_chance() -> float:
	return get_success_chance(GameManager.stats, GameManager.current_semester)


# Chance of the player if the given modifiers were applied, used to show what a choice changes
static func get_chance_after(modifiers: Array[StatModifier]) -> float:
	return get_success_chance(GameManager.get_stats_after(modifiers), GameManager.current_semester)


# Grade of the test: a random grade around the expected grade, rounded
static func roll_grade(values: Dictionary, semester: int) -> int:
	var expected: float = get_expected_grade(values, semester)
	return clampi(roundi(expected + randf_range(-GRADE_RANGE, GRADE_RANGE)), 0, int(MAX_GRADE))


# Short comment of the teacher, written in red pen under the grade
static func get_comment(grade: int) -> String:
	if grade >= 16:
		return "Excellent travail !"
	if grade >= 13:
		return "Bien, continue comme ça."
	if grade >= 10:
		return "C'est juste, mais c'est validé."
	if grade >= 7:
		return "Insuffisant, il faut plus de travail."
	return "Très insuffisant. Viens me voir."


# Writes a chance between 0 and 1 as a percentage: "57 %"
static func format_chance(chance: float) -> String:
	return "%d %%" % roundi(chance * 100.0)


# Writes a stat like the scores panel: "x1,20" for a multiplier, "57" for the other stats
static func format_stat(type: StatType.Type, value: float) -> String:
	if StatType.is_multiplier(type):
		return ("x%.2f" % value).replace(".", ",")
	return "%d" % value
