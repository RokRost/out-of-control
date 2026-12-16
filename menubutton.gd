extends Area2D

var touching_switch=false

func _mouse_enter() -> void:
	touching_switch = true

func _mouse_exit() -> void:
	touching_switch = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if(not $AudioStreamPlayer2D.playing):
		$AudioStreamPlayer2D.play()
	if (touching_switch == true):
		$AnimatedSprite2D.play("hover")
		if (Input.is_action_just_pressed("mouseclick")):
			get_tree().change_scene_to_file("res://mechascene.tscn")
	else:
		$AnimatedSprite2D.play("standard")
