class_name StatType

# Stats of the player: the gauges go from 0 to 100, the multipliers (see is_multiplier) from 0.5 to 2
enum Type {
	KNOWLEDGE,
	METHODOLOGY,
	ATTENDANCE,
	SLEEP,
	SOCIAL_LIFE,
	LEISURE
}

# name of the stat as shown to the player
# static: can be called directly on the class, without creating an instance (StatType.display_name(...))
static func display_name(type: Type) -> String:
	match type:
		Type.KNOWLEDGE:
			return "Connaissances"
		Type.METHODOLOGY:
			return "Méthodologie"
		Type.ATTENDANCE:
			return "Assiduité"
		Type.SLEEP:
			return "Sommeil"
		Type.SOCIAL_LIFE:
			return "Vie sociale"
		Type.LEISURE:
			return "Loisirs"
	return ""

# multipliers use _multiplier_bonus, the other stats (gauges) use _flat_bonus
static func is_multiplier(type: Type) -> bool:
	return type in [Type.METHODOLOGY, Type.ATTENDANCE, Type.SLEEP]
