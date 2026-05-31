extends State
class_name Run

var dir = Vector2.ZERO
var speed = 5000

@export var player : CharacterBody2D

func Enter():
	if player:
		print("Run")

func Update(delta):
	dir = Input.get_vector("left","right", "up", "down").normalized()
	if player.velocity == Vector2.ZERO:
		Transitioned.emit(self, "idle")
		

func Physics_Update(delta):
	player.velocity = dir * speed * delta
