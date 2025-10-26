extends Control
var score
var xp
@onready var highscore_label: Label = $MarginContainer/HBoxContainer/Highscore_label

@onready var exp_bar: Label = $MarginContainer/HBoxContainer/exp_bar


func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	highscore_label.text = "HIGH SCORE: " + str(score)
	exp_bar.text = "exp bar: " + str(xp) + "/100"
	#highscore_label.text = "HIGH SCORE: " + str(score) 
