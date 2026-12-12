extends CharacterBody2D

#@export var Weapon: CharacterBody2D
@onready var Player = get_tree().current_scene.get_node("Player")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
			
	look_at(Player.position)
		
