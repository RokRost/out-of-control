extends Node

var global_timer = 0
var wrong_control_add = [0,0,0,0]
var winlose = "N/A"
var temp_count = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AudioStreamPlayer.volume_db = -6
	$AudioStreamPlayer.play()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$portrait.play("default")
	if ($Switch1.ring_alarm == true):
		$Switch1/Alarm.alarm_blare()
		wrong_control_add[0] = 1
	else:
		$Switch1/Alarm.correct()
		wrong_control_add[0] = 0
	if ($Switch2.ring_alarm == true):
		$Switch2/Alarm.alarm_blare()
		wrong_control_add[1] = 1
	else:
		$Switch2/Alarm.correct()
		wrong_control_add[1] = 0
	if ($Switch3.ring_alarm == true):
		$Switch3/Alarm.alarm_blare()
		wrong_control_add[2] = 1
	else:
		$Switch3/Alarm.correct()
		wrong_control_add[2] = 0
	if ($Dragbar/DragbarCorrectPosition.ring_alarm == true):
		$Dragbar/BarAlarm.alarm_blare()
		wrong_control_add[3] = 1
	else:
		$Dragbar/BarAlarm.correct()
		wrong_control_add[3] = 0
	
	global_timer += delta
	
	if (global_timer >= 10):
		Global.game_result = "win"
		get_tree().change_scene_to_file("res://result_screen.tscn")
	
	temp_count = 0
	for i in wrong_control_add.size():
		temp_count += wrong_control_add[i]
	if (temp_count == 3):
		Global.game_result = "lose"
		get_tree().change_scene_to_file("res://result_screen.tscn")
