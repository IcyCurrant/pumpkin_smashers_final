extends CharacterBody2D

func _ready() -> void:
	print(self.get_path())
	add_to_group("player")

func _physics_process(delta: float) -> void:
	move_and_slide()
