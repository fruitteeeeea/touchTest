extends Control
#显示屏幕触控信息

# 保存当前触控的手指信息
var touches := {}

func _unhandled_input(event: InputEvent) -> void:
	# 手指按下
	if event is InputEventScreenTouch:
		if event.pressed:
			touches[event.index] = event.position
		else:
			touches.erase(event.index)

	# 手指拖动
	elif event is InputEventScreenDrag:
		touches[event.index] = event.position
	
	queue_redraw()


func _draw() -> void:
	# 画出触控点和 index
	for i in touches.keys():
		var pos: Vector2 = touches[i]
		
		# 画圆点
		draw_circle(pos, 20, Color(1, 0, 0))

		# 画 index 文本
		draw_string(
			get_theme_default_font(),
			pos + Vector2(25, 10),
			"ID: %d" % i,
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			16
		)
