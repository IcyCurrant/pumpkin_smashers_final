extends Node2D

var pumpkin_scene = preload("res://pumpkin/pumpkin.tscn")
var pumpkin

var row : int
var col : int

var total_row : int
var total_col : int

#var viewport_ := get_viewport_rect().size
var spawn_zone := Vector2(550, 300)

func _ready() -> void:
	total_row = int(spawn_zone.y/32)
	total_col = int(spawn_zone.y/32)
	
	row = 1
	col = 2
	
	$Timer.wait_time = randf_range(0.1,0.5)

func _on_timer_timeout() -> void:
	spawn_pumpkin()

func spawn_pumpkin():
	
	var pos = Vector2(
		randf_range(-spawn_zone.x/2,spawn_zone.x/2),
		randf_range(-spawn_zone.y/2,spawn_zone.y/2)
		)
	col = round(pos.x/32)
	row = round(pos.y/32)
	
	
	global_position = Vector2(col * 32,row * 32)
	pumpkin = pumpkin_scene.instantiate()
	pumpkin.global_position = global_position
	get_tree().root.add_child(pumpkin)
