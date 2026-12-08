extends Button

@export var grow_amout := 0.01
@export var grow_time := 0.15

const START_WIDTH := 48
const START_HEIGHT := 64


var tween: Tween
var target_scale := Vector2.ONE
var click_amount := 0.0
var level := 1
var clicks_until_reset := 0
var total_clicks_needed := 0
var colours := [
	Color.RED,
	Color.ORANGE,
	Color.YELLOW,
	Color.GREEN,
	Color.CYAN,
	Color.BLUE,
	Color.PURPLE,
	Color.HOT_PINK,
]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pivot_offset = size / 2
	total_clicks_needed = ceili(40.0 / (grow_amout * 100 / level)) + 1
	clicks_until_reset = total_clicks_needed


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var button_width := get_global_rect().size.x
	var screen_width := get_viewport_rect().size.x
	if button_width > screen_width + 50:
		level += 1
		reset_button()
func reset_button() -> void:
	if tween:
		tween.kill()
	scale = Vector2.ONE
	target_scale = Vector2.ONE
	click_amount = 0.0
	total_clicks_needed = ceili(40.0 / (grow_amout * 100 / level)) + 1
	clicks_until_reset = total_clicks_needed
	

func _on_pressed() -> void:
	click_amount += 1
	var grow = grow_amout * 100 / level
	target_scale += Vector2(grow, grow)
	clicks_until_reset -= 1
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(self, 'scale', target_scale, grow_time).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
