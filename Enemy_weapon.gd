extends Sprite2D

var Bullet = preload("res://bullet.tscn")
#@export var Weapon: CharacterBody2D
@onready var Player = get_tree().current_scene.get_node("Player")
@export var Bpos : CharacterBody2D
var Bullet1 = null
var shootable = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
#	Bullet1.add_collision_exception_with(Weapon)
	pass # Replace with function body.
var rounds_used = 0
@export var Spd : int = 50 * Global.difficulty
@export var timescale : int = 1
var last_shot = 0
var rd = 0
var shot_time = 0
var wep_s_t =0 

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Bullet1 != null:
		var collision_info_bullet = Bullet1.move_and_collide(Bullet1.velocity *delta * timescale)
		if (Time.get_ticks_msec()-shot_time)/1000.0 > 9 and shot_time !=0:
			Bullet1.queue_free()
		if collision_info_bullet:
			var enemy = collision_info_bullet.get_collider()
			if enemy is Node2D:
				var enmy = enemy.get_node_or_null("Camera2D")
				if enmy is Camera2D and enmy != null:
					get_tree().reload_current_scene()
					
					
	if (Time.get_ticks_msec()-last_shot) /1000.0 >= 10:
				Bullet1 = Bullet.instantiate()
				Bullet1.global_position = Bpos.position
				add_child(Bullet1)
				rounds_used += 1
				Bullet1.velocity = (Player.position - Bullet1.global_position).normalized() *Spd
				Bullet1.reparent(get_tree().current_scene)
				shot_time = Time.get_ticks_msec()
				last_shot = Time.get_ticks_msec()
			
		
