extends Node2D
@onready var item_spawner: Node2D = $item_spawner
var working  = false
var nuke: PackedScene 
var nuke_scene
func create_item():
		var spawner = item_spawner.get_child(randi_range(1,5))
		nuke_scene = nuke.instantiate()
		if is_instance_valid(nuke_scene) and is_instance_valid(spawner):
			nuke_scene.position = spawner.position
			print("Item is spawning")
			add_child(nuke_scene)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	nuke = preload("res://weapons/nuke/nuke.tscn")
	


# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_timer_timeout() -> void:
	if working:
		create_item()
	
