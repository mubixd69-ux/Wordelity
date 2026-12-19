extends Control

var on = false
var t = 0.0

func set_on(v):
	on = v
	queue_redraw()

func  _process(delta: float) -> void:
	if not on:
		return
	t += delta
	queue_redraw()

func _draw() -> void:
	if not on:
		return
	var c = size / 2
	for i in range(28):
		var a = i * TAU / 28.0 + 0.05 * sin(t * 2.0 + i)
		var dir = Vector2.from_angle(a)
		var pulse = 0.5 + 0.5 * sin(t * 2.0 + i * 1.7)
		var r0 = 330.0 + pulse * 60.0
		var r1 = r0 + 190.0 + pulse * 120.0
		draw_line(c + dir * r0, c + dir * r1, Color(1.0, 0.18, 0.58, 0.08 + pulse * 0.16), 3.0 + pulse * 3.0)
	
	
	
	
	
