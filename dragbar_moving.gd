extends Area2D

var timer = 0.0
var next_change = randf_range(5,10)
var ring_alarm = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_position.x = 438.0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (timer >= next_change):
		global_position.x = randf_range(122.0,411.0)
		timer = 0
		next_change = randf_range(5,10)
	for a in get_overlapping_areas():
		if (a.name == "DragbarBox"):
			#print(a.name)
			ring_alarm = false
	if (get_overlapping_areas().size() == 0):
		ring_alarm = true
		#print("NADA")
	timer += delta
