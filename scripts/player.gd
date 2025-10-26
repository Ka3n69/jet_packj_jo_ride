extends CharacterBody2D
@onready var beamer: Area2D = $beamer
#Shield, Homer ring, Extra hearts , Chest , Nukes (Seperately) -- A chest spawn every 100 score 
#code related with shield
@onready var shield:  = $Shield
var shield_active: bool = true
var xp
var extra_hearts  : int = 2
const UP_SPEED = 1200
const DOWN_SPEED = 40
@onready var platform: StaticBody2D = $"../platform"

func _ready() -> void:
	xp = 0
	
func _process(delta: float) -> void:
	if not shield_active and is_instance_valid(shield):
		shield.monitorable = false
		shield.monitor = false
	if shield_active and is_instance_valid(shield):
		shield.monitorable = false
		shield.monitor = false
		
	pass
		
		


func _physics_process(delta: float) -> void:
	
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	if Input.is_action_pressed("hover"):
		velocity.y = -1 * UP_SPEED 
	else:
		velocity.y = 1 * UP_SPEED 

	move_and_slide()

	

func _on_beamer_body_entered(body: Node2D) -> void:
	if body == StaticBody2D:
		pass
	
	body.queue_free()
	increase_exp()

func _on_kill_zone_body_entered(body: Node2D) -> void:
	if extra_hearts >= 1:
		extra_hearts -= 1
		pass
	else:
		queue_free()


func _on_shield_body_entered(body: Node2D) -> void:
	if body == StaticBody2D:
		pass
	body.queue_free()
	increase_exp()
func increase_exp():
	xp += randi_range(3,5)
	if xp >= 100:
		#add reward function
		xp = 0
		
