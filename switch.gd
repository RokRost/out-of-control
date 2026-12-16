extends Area2D
var correct_side = 1
var switch_side = 1
var ring_alarm = false
var touching_switch = false
var timer = 0.0
var next_change = randf_range(1,5)

func _mouse_enter() -> void:
	touching_switch = true

func _mouse_exit() -> void:
	touching_switch = false

func flick_switch() -> void:
	if (touching_switch == true and Input.is_action_just_pressed("mouseclick") ):
		if (switch_side == 1):
			$AnimatedSprite2D.play("movedown")
		elif (switch_side == -1):
			$AnimatedSprite2D.play("moveup")
		switch_side *= -1

func become_wrong() -> void:
	if (randi_range(1,100) < 81):
		correct_side *= -1

func _ready():
	$AnimatedSprite2D.play("up")
# Called when the node enters the scene tree for the first time.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (timer >= next_change):
		become_wrong()
		next_change = randf_range(1, 5)
		timer = 0
	flick_switch()
	if correct_side != switch_side:
		ring_alarm = true
	else:
		ring_alarm = false
		timer += delta
