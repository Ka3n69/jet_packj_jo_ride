extends CharacterBody2D
@onready var beamer: Area2D = $beamer


const SPEED = 400
@onready var platform: StaticBody2D = $"../platform"

func _ready() -> void:
	pass

func _physics_process(delta: float) -> void:
	
	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	if Input.is_action_pressed("hover"):
		velocity.y = -100 * SPEED * delta
	else:
		velocity.y = 100 * SPEED * delta

	move_and_slide()

	

func _on_beamer_body_entered(body: Node2D) -> void:
	if body == StaticBody2D:
		pass
	
	body.queue_free()
