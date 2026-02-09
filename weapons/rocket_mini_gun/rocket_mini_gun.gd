extends Node2D
var bullet
@onready var timer: Timer = $Timer
@onready var gun_point: Marker2D = $bullet_posiition
var bullet_scene
var enable_rocket_gun: bool = false
# Called when the node enters the scene tree for the first time.
func create_bullet():
	bullet = bullet_scene.instantiate()
	bullet.global_position = gun_point.global_position
	get_parent().get_parent().add_child(bullet)
func _ready() -> void:
	bullet_scene = preload("res://weapons/rocket_mini_gun/rocket.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.

	

func _on_timer_timeout() -> void:
	if enable_rocket_gun:
		create_bullet()
