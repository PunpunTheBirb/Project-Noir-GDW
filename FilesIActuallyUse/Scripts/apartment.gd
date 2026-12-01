extends Control

@onready var hud: Control = $Hud
@onready var information_panel1: Panel = $CanvasLayer/Gloves/InformationPanel
@onready var information_panel2: Panel = $CanvasLayer/Note/InformationPanel2
@onready var information_panel3: Panel = $CanvasLayer/Bloodstain/InformationPanel3
@onready var information_panel4: Panel = $CanvasLayer/Calender/InformationPanel4
@onready var information_panel5: Panel = $CanvasLayer/Lipstick/InformationPanel5
@onready var click_sound: AudioStreamPlayer2D = $ClickSound



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hud.show_return_button()
	information_panel1.hide()
	information_panel2.hide()
	information_panel3.hide()
	information_panel4.hide()
	information_panel5.hide()


func _on_gloves_pressed() -> void:
	information_panel1.show()
	click_sound.play()


func _on_note_pressed() -> void:
	information_panel2.show()
	click_sound.play()


func _on_bloodstain_pressed() -> void:
	information_panel3.show()
	click_sound.play()


func _on_close_pressed() -> void:
	information_panel1.hide()
	information_panel2.hide()
	information_panel3.hide()
	information_panel4.hide()
	information_panel5.hide()
	click_sound.play()


func _on_calender_pressed() -> void:
	information_panel4.show()
	click_sound.play()


func _on_lipstick_pressed() -> void:
	information_panel5.show()
	click_sound.play()
