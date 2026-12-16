extends StaticBody2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("correct")

func alarm_blare() -> void:
	if (not $AudioStreamPlayer2D.playing):
		$AudioStreamPlayer2D.play()
	$AnimatedSprite2D.play("alarm_ringing")

func correct() -> void:
	$AnimatedSprite2D.play("correct")
	$AudioStreamPlayer2D.stop()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
