extends Area2D

var touching_lever = false
var holding_lever = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _mouse_enter() -> void:
	touching_lever = true

func _mouse_exit() -> void:
	touching_lever = false


func drag_around() -> void:
	if (touching_lever == true and Input.is_action_pressed("mouseclick")):
		global_position = get_global_mouse_position()
		holding_lever = true
	elif (holding_lever == true and Input.is_action_pressed("mouseclick")):
		global_position = get_global_mouse_position()
	if (Input.is_action_just_released("mouseclick")):
		holding_lever = false
	global_position.y = 569.0
	if (global_position.x > 435.0):
		global_position.x = 435.0
	elif (global_position.x < 109.0):
		global_position.x = 109.0


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	drag_around()
