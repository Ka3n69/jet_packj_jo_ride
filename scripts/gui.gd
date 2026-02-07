extends Control
var score
var xp
var health
@onready var highscore_label: Label = $MarginContainer/HBoxContainer/Highscore_label

@onready var exp_bar: Label = $MarginContainer/HBoxContainer/exp_bar
@onready var health_label: Label = $MarginContainer/HBoxContainer/health_label


func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	highscore_label.text = "HIGH SCORE: " + str(score)
	exp_bar.text = "exp bar: " + str(xp) + "/100"
	health_label.text ="HEALTH: " + str(health)
	
	#highscore_label.text = "HIGH SCORE: " + str(score) 
