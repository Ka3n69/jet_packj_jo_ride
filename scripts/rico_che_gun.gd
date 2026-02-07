extends Node2D
var bullet: PackedScene
@onready var gun_pont: Marker2D = $gun_pont
var bulllet_scene
var enable :bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bullet = preload("res://scnes/rico_che_bullet.tscn")
	
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func shoot_bullet():
	#ground bias
	bulllet_scene = bullet.instantiate()
	bulllet_scene.position = gun_pont.global_position
	bulllet_scene.bias = bulllet_scene.Bias.Ground
	get_parent().get_parent().add_child(bulllet_scene)
	
	#ceilling bias
	bulllet_scene = bullet.instantiate()
	bulllet_scene.position = gun_pont.global_position
	bulllet_scene.bias = bulllet_scene.Bias.Ceilling
	get_parent().get_parent().add_child(bulllet_scene)



func _on_gun_cool_down_timeout() -> void:
	if enable:
		shoot_bullet()
