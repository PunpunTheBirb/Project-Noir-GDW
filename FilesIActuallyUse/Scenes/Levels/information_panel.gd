extends Panel

const OffSet: Vector2 = Vector2.ONE * 60.0
var opacity_tween: Tween = null

func _ready() -> void: hide()

func toggle(on: bool):
	if not is_inside_tree():
		return

	if is_instance_valid(opacity_tween):
		opacity_tween.kill()
		
	if on:
		show()
		modulate.a = 0.0
		tween_opacity(1.0)
	else:
		modulate.a = 1.0
		await  tween_opacity(0.0).finished
		hide()

func tween_opacity(to: float):
	if opacity_tween: opacity_tween.kill()
	opacity_tween = get_tree().create_tween()
	opacity_tween.tween_property(self, 'modulate:a', to, 0.3)
	return opacity_tween
