extends Area2D


@onready var cool_down_timer: Timer = $cool_down_timer
var not_cool_down = 1.5
var cool_down = 1.5
var timer_is_active: bool = false
@export var enable_sword: bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if enable_sword:
		cool_down_timer.connect("timeout",Callable(self,"_on_cool_down_ended"))
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:	
	pass

func _on_cool_down_ended():
	timer_is_active = !timer_is_active
	
	if timer_is_active:
		cool_down_timer.wait_time = not_cool_down
		_disable_sword()
	if !timer_is_active:
		cool_down_timer.wait_time = cool_down
		_enable_sword()
	
	
	
func _disable_sword():
	visible = false
	monitorable = false
	monitoring = false

func _enable_sword():
	visible = true
	monitorable= true
	monitoring = true
 


func _on_body_entered(body: Node2D) -> void:
	if body is StaticBody2D:
		pass
	if !enable_sword:
		pass
	
