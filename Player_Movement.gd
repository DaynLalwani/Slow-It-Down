extends CharacterBody2D


const SPEED = 300.0


func _physics_process(delta: float) -> void:
	var dir = Input.get_vector("Left","Right","Front","Back")
	velocity = dir*SPEED
	var col = move_and_collide(velocity * delta)
	if col:
		var wep = col.get_collider()
		if wep is Node2D:
			var vp = wep.get_node_or_null("Weapon")
			if vp is Sprite2D and not(get_node_or_null("Player/WeaponChar") is CharacterBody2D):
				vp.pick_up(get_node_or_null("Player"))
