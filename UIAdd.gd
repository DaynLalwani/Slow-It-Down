extends CanvasLayer

@export var Level_No : Label
@export var Diff : Label
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	Level_No.text = "Level : "+str(Global.level)
	Diff.text = "Difficulty :"+str(Global.difficulty)
