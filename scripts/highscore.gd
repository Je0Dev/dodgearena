class_name HighScore
extends RefCounted

## Best-score persistence. The save path is injectable so tests can point at
## their own file instead of the player's real high score.

var save_path: String = "user://highscore.txt"

func load_best() -> int:
	if not FileAccess.file_exists(save_path):
		return 0
	var file := FileAccess.open(save_path, FileAccess.READ)
	var value := int(file.get_line())
	file.close()
	return value

func save_best(score: int) -> void:
	var file := FileAccess.open(save_path, FileAccess.WRITE)
	file.store_string(str(score))
	file.close()