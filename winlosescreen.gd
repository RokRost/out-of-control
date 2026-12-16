extends AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(Global.game_result)
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Global.game_result == "lose"):
		play("lose")
		$AudioStreamPlayer2D.play()
	elif (Global.game_result == "win"):
		play("win")
