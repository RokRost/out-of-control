extends Area2D

var touching_switch=false

func _mouse_enter() -> void:
	touching_switch = true

func _mouse_exit() -> void:
	touching_switch = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.flip_h = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (touching_switch == true):
		$AnimatedSprite2D.play("hover")
		if (Input.is_action_just_pressed("mouseclick")):
			get_tree().change_scene_to_file("res://menu.tscn")
	else:
		$AnimatedSprite2D.play("standard")
