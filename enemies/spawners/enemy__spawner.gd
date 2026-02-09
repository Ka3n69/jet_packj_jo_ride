extends Node2D
var enemy_scene
enum Enemytype {
	GRUNT,
	
	
	
	
}
@onready var spawn_cool_down: Timer = $spawn_cool_down
@onready var spawn_points: Node2D = $spawn_points
var enemy
var working: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:

		enemy_scene= preload("res://enemies/brute/enemy.tscn")
		
	 # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	pass
	
	
func enemy_pos():
	if working:
		var rng = randi_range(1,5)
		var spawner = spawn_points.get_child(rng)
		enemy = enemy_scene.instantiate()
		enemy.position = spawner.position
		add_child(enemy)


	
	



func _on_spawn_cool_down_timeout() -> void:
	enemy_pos()


func _on_world_increase_enemy_speed() -> void:
	
	if is_instance_valid(enemy):
		
		enemy.speed *= 1.5

	
	
