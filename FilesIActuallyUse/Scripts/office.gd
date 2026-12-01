extends Control

@onready var click_sound: AudioStreamPlayer2D = $ClickSound

@onready var hud: Control = $Hud
var dialogue_active: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hud.show_return_button()
	Dialogic.timeline_ended.connect(_on_timeline_ended)

func _on_texture_button_pressed() -> void:
	if dialogue_active:
		return
		
	click_sound.play()
	dialogue_active = true
	Dialogic.start("res://FilesIActuallyUse/DialogicTimelines/Conclusions Timeline.dtl")
	
func _on_timeline_ended():
	dialogue_active = false
