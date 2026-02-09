extends RigidBody2D
var speed = 80000

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	linear_velocity.x = speed * delta
	


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


func _on_gun_kill_body_entered(body: Node2D) -> void:
	body.queue_free()
	queue_free()
