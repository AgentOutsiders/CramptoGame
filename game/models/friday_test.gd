# Test of every Friday afternoon: the player passes when their school score is at least PASS_SCORE out of 20
# The school score works like the mood: the knowledge, multiplied by the mean of the methodology and the attendance
# There is no random part: the school score of the moment decides the test
class_name FridayTest

# Stats used for the school score, in the order they are shown
const SCHOOL_STATS: Array = [StatType.Type.KNOWLEDGE, StatType.Type.METHODOLOGY, StatType.Type.ATTENDANCE]
# A knowledge of 100 with habits of x1 gives 20/20: the score is the knowledge divided by 5
const KNOWLEDGE_PER_POINT: float = 5.0
# A school score of 10 or more passes the test, otherwise the game is lost
const PASS_SCORE: float = 10.0
const MAX_SCORE: float = 20.0


# School score of the given stats, between 0 and 20
static func get_score(values: Dictionary) -> float:
	var knowledge: float = float(values.get(StatType.Type.KNOWLEDGE, 0.0))
	var habits: float = (float(values.get(StatType.Type.METHODOLOGY, 1.0)) + float(values.get(StatType.Type.ATTENDANCE, 1.0))) * 0.5
	return clampf(knowledge * habits / KNOWLEDGE_PER_POINT, 0.0, MAX_SCORE)


# School score of the player now, with their real stats
static func get_current_score() -> float:
	return get_score(GameManager.stats)


# School score of the player if the given modifiers were applied, used to show what a choice changes
static func get_score_after(modifiers: Array[StatModifier]) -> float:
	return get_score(GameManager.get_stats_after(modifiers))


# True when the score passes the test
# The score is rounded like it is written, so a score shown as "10,0" always passes
static func is_passing(score: float) -> bool:
	return snappedf(score, 0.1) >= PASS_SCORE


# Short comment of the teacher, written in red pen on the copy
static func get_comment(score: float) -> String:
	if not is_passing(score):
		return "Insuffisant. Viens me voir."
	if score >= 16.0:
		return "Excellent travail !"
	if score >= 13.0:
		return "Bien, continue comme ça."
	return "C'est juste, mais c'est validé."


# Writes a score with one decimal and a comma: "12,5"
static func format_score(score: float) -> String:
	return ("%.1f" % snappedf(score, 0.1)).replace(".", ",")
