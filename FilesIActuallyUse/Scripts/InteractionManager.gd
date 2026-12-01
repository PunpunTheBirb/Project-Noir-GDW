extends Node

var dialogue_active = false

func interact():
	if dialogue_active:
		return

	dialogue_active = true
	Dialogic.start("Opening")

func _ready():
	Dialogic.timeline_ended.connect(_on_timeline_ended)

func _on_timeline_ended():
	dialogue_active = false
