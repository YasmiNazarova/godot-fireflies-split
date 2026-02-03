extends Node2D

var fireflies = []
var split_mode = false
var split_group = []

func _ready():
	fireflies = get_children()

func activate_split():
	if not get_parent().has_node("SplitGroup"):
		print("Ошибка: узел SplitGroup не найден")
		return
	split_mode = true
	split_group.clear()
	var half = fireflies.size() / 2
	for i in range(fireflies.size()):
		if i >= half:
			var f = fireflies[i]
			remove_child(f)
			get_parent().get_node("SplitGroup").add_child(f)
			split_group.append(f)

func deactivate_split():
	if not get_parent().has_node("SplitGroup"):
		print("Ошибка: узел SplitGroup не найден")
		return
	split_mode = false
	for f in split_group:
		get_parent().get_node("SplitGroup").remove_child(f)
		add_child(f)
	split_group.clear()

func _process(delta):
	if split_mode:
		var dir = Vector2.ZERO
		if Input.is_action_pressed("up"): dir.y -= 1
		if Input.is_action_pressed("down"): dir.y += 1
		if Input.is_action_pressed("left"): dir.x -= 1
		if Input.is_action_pressed("right"): dir.x += 1
		get_parent().get_node("SplitGroup").position += dir * 100 * delta
