extends CharacterBody2D
var beamer_active: bool = true
@onready var dash_timer: Timer = $dash_timer
var DASH_SPEED = 16000
var dashing: bool = false
@onready var beamer: Area2D = $beamer
#Shield, Homer ring, Extra hearts , Chest , Nukes (Seperately) -- A chest spawn every 100 score 
#code related with shield
@onready var shield: Area2D = $shield
@onready var dash_position  = get_node("dash_position")
var shield_durability
var shield_active: bool = true
var xp
var extra_hearts  : float = 0.1
const UP_SPEED = 1500
const DOWN_SPEED = 40
@onready var platform: StaticBody2D = $"../platform"
var starting_position
var life_steal: bool = true
var soul_modifier
var horizontal_speed = 1500
func on_nuke_started():
	print("Hey i am a nuke")

#dash mechanic 
func _player_dash():
	if dashing:
		return
	
	dashing = true
	print("The player is in dash")
	dash_timer.start()

func _ready() -> void:	
	soul_modifier  = 0
	shield_durability = 1
	starting_position = position
	xp = 0



func _physics_process(delta: float) -> void:
	
	if Input.is_action_pressed("dash") and !dashing:
		_player_dash()
		velocity.x = 1 * DASH_SPEED
		move_and_slide()
	# Add the gravity.
	if not is_on_floor():
		velocity.y += get_gravity().y * delta


	# Handle jump.


	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	
	
	
	velocity = Vector2.ZERO
	if Input.is_action_pressed("hover"):
		velocity.y = -1 * UP_SPEED 
	if Input.is_action_pressed("go_down"):
		velocity.y = 1 * UP_SPEED 
	if Input.is_action_pressed("move_forward"):
		velocity.x = 1 * horizontal_speed
	if Input.is_action_pressed("move_backward"):
		velocity.x = -1  * horizontal_speed
	
	move_and_slide()

	
	

func _on_beamer_body_entered(body: Node2D) -> void:

	
	if beamer_active:
		if body == StaticBody2D:
			return
	
		_kill_enemy(body)

func _on_kill_zone_body_entered(_body: Node2D) -> void:
	if !dashing:
		if extra_hearts >= 1:
			extra_hearts -= 1
			pass
		if extra_hearts <= 1:
			queue_free()




func increase_exp():
	xp += randi_range(3,5)
	if xp >= 100:
		#add reward function
		xp = 0
		


func _on_shield_body_entered(body: Node2D) -> void:
	print(body)
	if shield_active:
		_shield_absorb_hit(body)
		


	
func _shield_absorb_hit(enemy):
		shield_durability -= 1
		if enemy == StaticBody2D:
			pass

		print(enemy)
		_kill_enemy(enemy)
		if shield_durability == 0:
			shield.visible = false
			print("shield disabled")
			shield.monitorable = false
			shield.monitoring = false
			var cool_down = Timer.new()
			cool_down.one_shot = true
			cool_down.autostart = true
			cool_down.wait_time = 5
			add_child(cool_down)
			cool_down.connect("timeout",Callable(self,"reset_shield_timer"))
			cool_down.start()
	
			
func reset_shield_timer():
	shield.visible = true
	shield_durability = 2
	shield.monitorable = true
	shield.monitoring = true
	
	


func _on_homer_ring_body_entered(body: Node2D) -> void:
		_homer_ring(body)
		
		
func _homer_ring(enemy):
	if enemy == StaticBody2D:
		pass
	_kill_enemy(enemy)

func _kill_enemy(enemy):
	enemy.queue_free()
	increase_exp()
	if life_steal:
		life_steal_updater()

	
func life_steal_updater():
		soul_modifier += 0.5
		
		if soul_modifier == 1:
			print("Health updated")
			extra_hearts += 1
			soul_modifier = 0
			
		
		


func _on_dash_timer_timeout() -> void:
	print("The dash has ended")
	dashing = false
