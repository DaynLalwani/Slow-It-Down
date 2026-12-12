extends Node2D

@export var Player : CharacterBody2D
var EnemyPrefab = preload("res://Enemy Frames/enemy.tscn")
var current_level = Global.level

var Enemies = {}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#Level 1 Spawn Enemys
	Global.difficulty = randi_range(1,11)
	for i in range(current_level):
		Enemies[i] = EnemyPrefab.instantiate()
		Enemies[i].global_position = Player.position +( Vector2.from_angle(deg_to_rad((360/current_level)*i)) * 400)
		add_child(Enemies[i])

	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var ee = false
	for x in Enemies.values():
		if x:
			ee = true
			break
	if not ee :
		print(Global.level)
		Global.level += 1
		get_tree().reload_current_scene()
	if Input.is_action_just_pressed("Reset_Level"):
		get_tree().reload_current_scene()
