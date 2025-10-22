extends Node2D
var enemy_scene
@onready var spawn_cool_down: Timer = $spawn_cool_down

@onready var spawn_points: Node2D = $spawn_points


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemy_scene= preload("res://scnes/enemy.tscn")
	
	 # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
@warning_ignore("unused_parameter")
func _process(delta: float) -> void:
	pass
	
	
func enemy_pos():
	var enemy = enemy_scene.instantiate()
	var rng = randi_range(1,5)
	var spawner = spawn_points.get_child(rng)
	enemy.position = spawner.position
	add_child(enemy)
	
	


func _on_spawn_cool_down_timeout() -> void:
	enemy_pos()
