extends SceneTree

## Screenshot helper used to regenerate README images:
##   godot --path . -s scripts/screenshot.gd <scene> <output.png>
## Loads the scene, lets it settle for a moment, then saves a viewport capture.

var _scene_path := "res://scenes/title.tscn"
var _output_path := "user://screenshot.png"
var _elapsed := 0.0

func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() >= 1:
		_scene_path = args[0]
	if args.size() >= 2:
		_output_path = args[1]
	root.add_child(load(_scene_path).instantiate())

func _process(delta: float) -> bool:
	_elapsed += delta
	if _elapsed < 2.0:
		return false
	var image := root.get_texture().get_image()
	image.save_png(_output_path)
	print("Saved screenshot to ", _output_path)
	return true