extends CharacterBody2D

func _process(delta):
	if Input.is_action_just_pressed("split"):
		$FirefliesGroup.activate_split()
	if Input.is_action_just_pressed("unsplit"):
		$FirefliesGroup.deactivate_split()
