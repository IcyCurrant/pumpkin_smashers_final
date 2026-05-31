extends State
class_name Idle

@export var player : CharacterBody2D

var dir = Vector2.ZERO
var speed = 5000

func Enter():
	if player:
		print("Idle")
	else:
		print("no")

func Update(delta):
	dir = Input.get_vector("left","right", "up", "down").normalized()
	if player.velocity != Vector2.ZERO:
		Transitioned.emit(self, "run")

func Physics_Update(delta):
	if player:
		player.velocity = dir * speed * delta
