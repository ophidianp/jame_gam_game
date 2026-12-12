extends Control




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


func _process(delta: float) -> void:
		if Input.is_action_just_pressed("pause"):
			visible = not visible
			get_tree().paused = true
		


func _on_resume_pause_pressed() -> void:
	get_tree().paused = false
