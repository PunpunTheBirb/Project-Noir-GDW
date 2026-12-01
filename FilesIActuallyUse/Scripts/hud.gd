extends Control

@onready var return_button: Button = $CanvasLayer/HBoxContainer/ReturnButton
@onready var notes_panel: ColorRect = $"CanvasLayer/Notes Panel"
@onready var notes_editable_text: TextEdit = $"CanvasLayer/Notes Panel/NotesEditableText"

var notes_open

const SAVE_PATH = "user://investigation_notes.txt"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	return_button.hide()
	notes_panel.hide()
	notes_open = false
	
	load_notes()
	notes_editable_text.text_changed.connect(save_notes)

func show_return_button():
	return_button.show()

func save_notes():
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)

	if file:
		file.store_string(notes_editable_text.text)

func load_notes():
	if FileAccess.file_exists(SAVE_PATH):
		var file = FileAccess.open(SAVE_PATH, FileAccess.READ)

		if file:
			notes_editable_text.text = file.get_as_text()

func _on_open_notes_button_toggled(toggled_on: bool) -> void:
	notes_panel.visible = toggled_on
	notes_editable_text.grab_focus()


func _on_return_button_pressed() -> void:
	get_tree().change_scene_to_file("res://FilesIActuallyUse/Scenes/Levels/City Map.tscn")
