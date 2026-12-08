extends Button

@export var grow_amout := 0.01
@export var grow_time := 0.15

var tween: Tween
var target_scale := Vector2.ONE
var click_amount := 1.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	pivot_offset = size / 2


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_pressed() -> void:

	click_amount += 1
	var grow = grow_amout * click_amount
	target_scale += Vector2(grow, grow)
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(self, 'scale', target_scale, grow_time).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
