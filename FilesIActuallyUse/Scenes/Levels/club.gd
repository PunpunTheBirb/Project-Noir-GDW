extends Control

@onready var hud: Control = $Hud
@onready var click_sound: AudioStreamPlayer2D = $ClickSound

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hud.show_return_button()


func _on_texture_button_pressed() -> void:
	Dialogic.start("res://FilesIActuallyUse/DialogicTimelines/femtimeline.dtl")
	click_sound.play()
