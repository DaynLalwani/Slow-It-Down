extends Sprite2D

@export var Bullet1: CharacterBody2D
@export var Weapon: CharacterBody2D
@export var self_coll:CollisionPolygon2D
var shootable = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Bullet1.add_collision_exception_with(Weapon)

var Dropped = true
var drop_weap = preload("res://wep_drop.tscn")
var rounds_used = 0
@export var Spd : int = 50 * Global.difficulty
@export var timescale : int = 1
var rd = 0
var shot_time = 0
var wep_s_t =0 
var process = true
# Called every frame. 'delta' is the elapsed time since the previous frame.

func pick_up(player : Node2D):
	if Dropped:
		var plr = player
		Weapon.reparent(plr)
		Dropped = false
		shootable = true
		Weapon.position = Vector2.RIGHT * 65
		Weapon.look_at(get_global_mouse_position()-Weapon.position)
		self_coll.disabled = true
		Weapon.rotation_degrees = 0

func _process(delta: float) -> void:
	if Bullet1:
		var collision_info_bullet = Bullet1.move_and_collide(Bullet1.velocity *delta * timescale)
		if (Time.get_ticks_msec()-shot_time)/1000.0 > 5 and shot_time !=0:
			Bullet1.queue_free()
		if collision_info_bullet:
			var enemy = collision_info_bullet.get_collider()
			if enemy is Node2D:
				var enmy = enemy.get_node_or_null("ensprite")
				if enmy is AnimatedSprite2D and enmy != null and process:
					process = false
					enmy.play("Break")
					await  enmy.animation_finished
					Bullet1.queue_free()
					
					var NW = drop_weap.instantiate()
					get_tree().current_scene.add_child(NW)

					NW.global_position = enmy.global_position
					enemy.queue_free()
					process = true
	if Weapon and not Dropped:
		var collision_info_gun = Weapon.move_and_collide(Weapon.velocity * delta * timescale)
		if collision_info_gun:
			var enemy = collision_info_gun.get_collider()
			if enemy is Node2D:
				var enmy = enemy.get_node_or_null("ensprite")
				if enmy and enmy is AnimatedSprite2D:
					enmy.play("Break")
					await enmy.animation_finished
					Weapon.queue_free()
					enemy.queue_free()
	if not shootable and not Dropped and false:
		Weapon.rotation_degrees = rd
		rd += Spd/300
	
	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and shootable:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			if rounds_used == 0:
				print("Fired")
				rounds_used += 1
				var coll = Bullet1.get_node("CollisionShape2D")
				if coll is CollisionShape2D:
					coll.disabled = false
				Bullet1.velocity = (get_global_mouse_position() - Bullet1.global_position).normalized() *Spd
				Bullet1.reparent(get_tree().current_scene)
				shot_time = Time.get_ticks_msec()
				
			else :
				print("Empty")
	if event is InputEventKey and shootable:
		if event.key_label == KEY_Q:
			print("Throwing The Weapon")
			self_coll.disabled = false
			Weapon.velocity = (get_global_mouse_position() - Weapon.global_position).normalized() * (Spd/2)
			Weapon.reparent(get_tree().current_scene)
			shootable = false
			
			
		
