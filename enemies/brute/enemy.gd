extends RigidBody2D
var speed = 80000
var exp_element: PackedScene
var Exp
@onready var exp_spawn: Marker2D = $exp_spawn
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("enemy_group")

	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	linear_velocity.x = -speed * delta
	
	

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:


	queue_free()
