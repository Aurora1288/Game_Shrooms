extends Resource
class_name saves

@export var best_score: int = 0

func save():
	ResourceSaver.save(self, "user://best_score_save.tres")
	
static func load_or_create() -> saves:
	var res: saves = load("user://best_score_save.tres") as saves
	if not res:
		res = saves.new()
	return res
	
