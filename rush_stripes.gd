extends Control

var offset = 0.0
var burning = false

func set_burning(on):
	burning = on
	queue_redraw()

func _process(delta: float):
	if not burning:
		return
	offset = fmod(offset + 70.0 * delta, 26.0)
	queue_redraw()

func _draw() -> void:
	if not burning:
		return
	var bar = get_parent()
	var w = size.x * (bar.value / bar.max_value)
	var h = size.y
	var x = offset - h
	while x < w + h:
		var t0 = maxf(0.0, (x - w) / h)
		var t1 = minf(1.0, x / h)
		if t1 > t0:
			draw_line(Vector2(x - h * t0, h * t0), Vector2(x - h * t1, h * t1), Color(1, 1, 1, 0.25), 9.0)
		x += 26.0
