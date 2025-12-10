extends Node2D


@onready var joystick: Joystick = $CanvasLayer/TouchTest/Joystick
@onready var test_body: CharacterBody2D = $TestBody
@onready var label: Label = $CanvasLayer/TouchTest/Label



func _physics_process(delta: float) -> void:
	label.text = str(joystick.get_move_dir())
	test_body.move_and_collide(joystick.get_move_dir() * 10)
