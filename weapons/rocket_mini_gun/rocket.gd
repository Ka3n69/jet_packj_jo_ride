extends RigidBody2D
@onready var aod: Area2D = $aod
var not_exploding: bool = true
var enabled: bool = false
var speed = 8000 * 5
@onready var rocket_life_span: Timer = $rocket_life_span
@onready var enemy_collider: Area2D = $enemy_collider





func explode(enemy):
	
	not_exploding = false
	linear_velocity.x = 0
	sleeping = true
	global_position = enemy.global_position
	gravity_scale = 0
	enemy.queue_free()
	enemy_collider.get_node("Area2D").disabled = true

	aod.get_node("rocket_explosive_range").disabled = false
	rocket_life_span.start()
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
		pass




# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not_exploding:
		linear_velocity.x = speed * delta





func _on_rocket_life_span_timeout() -> void:
	queue_free()
	
	
	
	
	


func _on_enemy_collider_body_entered(body: Node2D) -> void:
	explode(body)
	


func _on_aod_body_entered(body: Node2D) -> void:
	if not_exploding == false:
		body.queue_free()
		
