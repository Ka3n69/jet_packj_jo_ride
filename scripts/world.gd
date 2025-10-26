extends Node2D

#powerup goals
#timer related variables
signal increase_enemy_speed
var enemy_scene : PackedScene
var last_tome
var game_timer_float: float = 0.0
var game_timer: float = 0.0
var enemy_spawner_group: Array
var score = 0
var spawn_timer
var spawn_timer_active: bool = false
var score_timer_active: bool = false
@onready var gui: Control = $gui
@export var enemy_speed : int 
var global_exp: int
@onready var player: CharacterBody2D = $player



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	#exp code

	#high score code
	
	score = -5
	#code related tro enemy spawner
	enemy_spawner_group = get_tree().get_nodes_in_group("enemy_spawner")
	enemy_scene= preload("res://scnes/enemy.tscn")
	
	for spawner in enemy_spawner_group:
		spawn_timer = spawner.get_node("spawn_cool_down")
		
func _process(delta: float) -> void:
	#exp related shit
	if is_instance_valid(player):
		global_exp = player.xp
		gui.xp= global_exp
	
	
	
	
	#score related shit
	
	gui.score = score
#code relatred to the amping of the difficulty
	game_timer_float += delta
	game_timer = roundf(game_timer_float)
	print(game_timer)
	if int(game_timer) % 5 == 0 and not spawn_timer_active :
		spawn_timer_active = true
		amp_up_difficulty()

	if int(game_timer) % 5 != 0:
		spawn_timer_active= false 
#code related to highscore
	if int(game_timer) % 3 == 0 and not score_timer_active:
		score_timer_active = true
		update_score()
		emit_signal("increase_enemy_speed")
	if int(game_timer) % 3 != 0:
		score_timer_active = false
	if Input.is_action_pressed("reset"):
		get_tree().reload_current_scene()
		
	if is_instance_valid('enemy'):
		pass
		


func update_score():
	
	score = score + 5
	
	
func amp_up_difficulty():
	if is_instance_valid(spawn_timer):
		
			spawn_timer.wait_time *= 0.992 # Replace with function body.

			spawn_timer.wait_time = max(spawn_timer.wait_time * 0.95, 0.5)
		
	
 
