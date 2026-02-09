extends RigidBody2D
var speed = 40000
var enemy_spawner_group 
signal nuke_triggered



func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	linear_velocity.x = -speed * delta

func _on_area_2d_body_entered(body: Node2D) -> void:

	if body is CharacterBody2D:
		
		print("Hey i am a player")
		emit_signal('nuke_triggered')
		queue_free()
