extends Area2D


@onready var cool_down_timer: Timer = $cool_down_timer
var not_cool_down = 1.5
var cool_down = 1.5
var timer_is_active: bool = false
var enable_ring:bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:

	if enable_ring:
		cool_down_timer.connect("timeout",Callable(self,"_on_cool_down_ended"))
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_cool_down_ended():
	timer_is_active = !timer_is_active
	
	if timer_is_active:
		cool_down_timer.wait_time = not_cool_down
		_disable_homer_ring()
	else:
		cool_down_timer.wait_time = cool_down
		_enable_homer_ring()
	
	
	
func _disable_homer_ring():
	visible = false
	monitorable = false
	monitoring = false

func _enable_homer_ring():
	visible = true
	monitorable= true
	monitoring = true
