extends State
class_name Harvest

@export var player : CharacterBody2D

var dir = Vector2.ZERO
var speed = 5000


func Enter():
	print("harvest")

func Update(delta):
	if Input.is_action_pressed("smash"):
		pass
