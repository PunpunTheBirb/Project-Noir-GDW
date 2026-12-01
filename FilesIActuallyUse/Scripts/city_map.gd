extends Control

@onready var information_panel: Panel = $CanvasLayer/InformationPanel

func _ready() -> void:
	pass

func _on_appartments_button_pressed() -> void:
	get_tree().change_scene_to_file("res://FilesIActuallyUse/Scenes/Levels/apartment.tscn")


func _on_office_button_pressed() -> void:
	get_tree().change_scene_to_file("res://FilesIActuallyUse/Scenes/Levels/Office.tscn")


func _on_boxing_ring_button_pressed() -> void:
	get_tree().change_scene_to_file("res://FilesIActuallyUse/Scenes/Levels/BoxingRing.tscn")


func _on_club_button_pressed() -> void:
	get_tree().change_scene_to_file("res://FilesIActuallyUse/Scenes/Levels/Club.tscn")


func _on_close_pressed() -> void:
	pass
