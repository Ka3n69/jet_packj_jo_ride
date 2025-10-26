extends Node2D
var bullet_scene
var bullet
var gun_enable: bool = true
var marker_position  
@onready var gun_point: Marker2D = $gun_point

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bullet_scene = preload("res://scnes/normal_bullet.tscn")
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func create_bullet():
	
	bullet = bullet_scene.instantiate()
	bullet.global_position = gun_point.global_position
	get_parent().get_parent().add_child(bullet)


func _on_shoot_cool_down_timeout() -> void:
	if gun_enable:
		create_bullet()
