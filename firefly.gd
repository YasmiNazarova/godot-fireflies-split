extends Node2D

var target = Vector2.ZERO
var timer = 0.0
var active = true

func _ready():
	choose_new_target()

func _process(delta):
	if not active:
		return
	timer -= delta
	if timer <= 0:
		choose_new_target()
	position = position.lerp(target, 0.02)

func choose_new_target():
	target = position + Vector2(randf() * 100 - 50, randf() * 100 - 50)
	timer = randf() * 2.0 + 1.0

func set_active(value: bool):
	active = value
