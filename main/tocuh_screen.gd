extends Sprite2D

@onready var pointer: Sprite2D = $"../../../TestBody/Pointer"

var is_sliding := false
var slide_finger := -1
var last_x := 0.0

var angular_velocity := 0.0
var friction := 0.9

# 灵敏度：拖动多少像素转多少弧度
var rotate_sensitivity := 0.0009

func _input(event):
	if event is InputEventScreenTouch or InputEventScreenDrag:
		if event.position.y >= _viewport_center_y():
			return
	
	if event is InputEventScreenTouch:
		_handle_touch(event)
	elif event is InputEventScreenDrag:
		_handle_drag(event)


func _handle_touch(event: InputEventScreenTouch):
	if event.pressed:
		# 只允许单指控制
		if slide_finger == -1:
			slide_finger = event.index
			last_x = event.position.x
			is_sliding = true
	else:
		if event.index == slide_finger:
			slide_finger = -1
			is_sliding = false


func _handle_drag(event: InputEventScreenDrag):
	if not is_sliding:
		return
	
	if event.index != slide_finger:
		return

	var delta_x := event.position.x - last_x
	last_x = event.position.x

	angular_velocity = delta_x * rotate_sensitivity * 5.0


func _process(delta):
	if abs(angular_velocity) > 0.001:
		pointer.rotation += angular_velocity
		angular_velocity *= friction
	
	# 限制旋转角度（-45° ～ +45°）
	pointer.rotation = clamp(
		pointer.rotation,
		deg_to_rad(-90) + deg_to_rad(-75),
		deg_to_rad(-90) + deg_to_rad(75)
	)


#屏幕正中心
func _viewport_center_y() -> float:
	var visible_height := get_viewport().get_visible_rect().size.y
	var center_y := visible_height / 2.0
	return center_y
