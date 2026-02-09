extends RigidBody2D
var speed = 40000
var dir = deg_to_rad(45)
var enemy_bounce = 0
enum Bias {Ground, Ceilling}
var bias = Bias.Ceilling
func rico_che(enemy):
	if enemy is RigidBody2D:
		enemy.queue_free()
		enemy_bounce += 1 

	if enemy_bounce == 5:
		queue_free()
	
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if bias == Bias.Ceilling:
		
		dir = deg_to_rad(-45)
		gravity_scale = -gravity_scale
		 # Replace with function body.
	if bias == Bias.Ground:
		dir = deg_to_rad(45)

func _physics_process(delta: float) -> void:
	linear_velocity.x = speed * delta 


# Called every frame. 'delta' is the elapsed time since the previous frame.






func _on_kill_zonmme_body_entered(body: Node2D) -> void:

	rico_che(body)


func _on_visible_on_screen_enabler_2d_screen_exited() -> void:
	queue_free()


func _on_body_shape_entered(body_rid: RID, body: Node, body_shape_index: int, local_shape_index: int) -> void:
		pass
		if body is StaticBody2D:
			linear_velocity.y = -speed * 1000 
		
