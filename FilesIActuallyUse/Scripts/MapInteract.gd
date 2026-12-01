extends TextureButton

@onready var textlabel = $LocationPopupTextLabel

func _ready() -> void:
	mouse_entered.connect(on_mouse_entered)
	mouse_exited.connect(on_mouse_exited)
	
func on_mouse_entered():
	textlabel.toggle(true)

func on_mouse_exited():
	textlabel.toggle(false)
