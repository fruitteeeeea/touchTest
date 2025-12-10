extends Sprite2D
class_name Joystick

var max_len = 70.0
var ondraging = -1

@onready var point: Sprite2D = $point

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch or event is InputEventScreenDrag:
		var pos_y : float = event.position.y
		var finger_id : int = event.index

		# 1. 还未进入拖拽状态
		if ondraging == -1:
			# 必须在下半屏，才能进入拖拽
			if pos_y >= _viewport_center_y() and (event is InputEventScreenTouch and event.pressed):
				update_joysitck_pos(event.position) #如果是第一次触摸的话 先确认摇杆的位置 
				ondraging = finger_id
				_handle_joystick(event)

		# 2. 已经在拖拽状态 → 只响应同一个手指
		elif finger_id == ondraging:
			# 手指抬起 → 结束拖拽状态
			if event is InputEventScreenTouch and not event.pressed:
				hide()
				set_center()
				ondraging = -1
			else:
				_handle_joystick(event)


func _handle_joystick(event: InputEvent) -> void:
	if event is InputEventScreenDrag or (event is InputEventScreenTouch and event.is_pressed()):
		
		var mouse_pos = (event.position - self.global_position).length()
		
		if mouse_pos <= max_len or event.get_index() == ondraging:
			show()
			ondraging = event.get_index()
			point.set_global_position(event.position)

		if point.position.length() > max_len:
			point.set_position(get_point_pos().normalized() * max_len)

#屏幕正中心
func _viewport_center_y() -> float:
	var visible_height := get_viewport().get_visible_rect().size.y
	var center_y := visible_height / 2.0
	return center_y


#更新摇杆的位置
func  update_joysitck_pos(pos : Vector2) -> void:
	if ondraging == -1:
		print("更新摇杆位置。")
		global_position = pos


func get_point_pos() -> Vector2:
	return point.position


func set_center() -> void:
	var tween = get_tree().create_tween().set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)
	tween.tween_property(point, "position", Vector2.ZERO, .1)


func get_move_dir() -> Vector2:
	return get_point_pos().normalized()
