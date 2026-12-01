extends Control

const SAVE_PATH = "user://investigation_notes.txt"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		DirAccess.remove_absolute(
			ProjectSettings.globalize_path(SAVE_PATH)
		)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_start_game_button_pressed() -> void:
	get_tree().change_scene_to_file("res://FilesIActuallyUse/Scenes/Other/OpeningDialogue.tscn")


func _on_exit_game_button_pressed() -> void:
	get_tree().quit()
